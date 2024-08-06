From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add phanirithvij, init distrobox-tui, gh-i, gitcs, go-mtree, gup
Date: Tue, 06 Aug 2024 21:16:03 +0000
Message-ID: <332765.rc1706123395@nixpkgs.nixlore.dev>
In-Reply-To: <332765.patch.bbf1124513eb@nixpkgs.nixlore.dev>
References: <332765@nixpkgs.nixlore.dev> <332765.patch.bbf1124513eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332765#discussion_r1706123395
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitcs/package.nix b/pkgs/by-name/gi/gitcs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Scan local git repositories and generate a visual contributions graph.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

must not end in period
