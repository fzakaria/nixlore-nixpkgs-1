From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Tue, 06 Aug 2024 23:01:11 +0000
Message-ID: <332765.rc1706196585@nixpkgs.nixlore.dev>
In-Reply-To: <332765.rc1706123570@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev> <332765.rc1706123570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1706196585
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogup/package.nix b/pkgs/by-name/go/gogup/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    description = "gup - Update binaries installed by 'go install' with goroutines.";

Also probably shouldn't start with `gup -`
