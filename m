From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: init at 2024.3.922
Date: Mon, 14 Oct 2024 18:50:12 +0000
Message-ID: <348595.rc1799952356@nixpkgs.nixlore.dev>
In-Reply-To: <348595.rc1799927182@nixpkgs.nixlore.dev>
References: <348595@nixpkgs.nixlore.dev> <348595.rc1799927182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348595#discussion_r1799952356
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seq-cli/deps.nix b/pkgs/by-name/se/seq-cli/deps.nix

I was not aware of that, however now that i ran `nix-build -A seq-cli.fetch-deps && ./result pkgs/by-name/se/seq-cli/deps.nix` the build seems to complain about formatting. Is there anything i can do about that failing check?
