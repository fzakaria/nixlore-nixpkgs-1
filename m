From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: init at 2024.3.922
Date: Mon, 14 Oct 2024 20:06:59 +0000
Message-ID: <348595.rc1800012990@nixpkgs.nixlore.dev>
In-Reply-To: <348595.rc1799927182@nixpkgs.nixlore.dev>
References: <348595@nixpkgs.nixlore.dev> <348595.rc1799927182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348595#discussion_r1800012990
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seq-cli/deps.nix b/pkgs/by-name/se/seq-cli/deps.nix

For now we've just been ignoring that error as the standard is to not format auto-generated files.

(the actual standard is to not auto-generate nix, but that's blocked on us migrating `fetch-deps` to some other format)
