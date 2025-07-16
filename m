From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jdk8
Date: Wed, 16 Jul 2025 12:06:26 +0000
Message-ID: <425323.c3078278178@nixpkgs.nixlore.dev>
In-Reply-To: <425323@nixpkgs.nixlore.dev>
References: <425323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425323#issuecomment-3078278178
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about others, but, to me, this seems like a poorly documented change by Nix and possibly not intended... Either way, I'll make a PR to fix the postFixup script.

EDIT: apparently this problem is known by the Nix team (search for "outputs" in https://nix.dev/manual/nix/2.30/development/json-guideline.html?highlight=outputs#json-guideline)
