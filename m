From: "gauravjuvekar" <gauravjuvekar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: check FQDN for flake attribute
Date: Tue, 24 Sep 2024 04:46:40 +0000
Message-ID: <315234.c2370145598@nixpkgs.nixlore.dev>
In-Reply-To: <315234@nixpkgs.nixlore.dev>
References: <315234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315234#issuecomment-2370145598
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try changing this to follow what home-manager does after similar PR was merged there.

It will try whichever one of `hostname -f` , `hostname` and `hostname -s` matches first.
