From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xan: init at 0.42.0
Date: Tue, 28 Jan 2025 16:10:39 +0000
Message-ID: <375564.rc1932458384@nixpkgs.nixlore.dev>
In-Reply-To: <375564.rc1929888870@nixpkgs.nixlore.dev>
References: <375564@nixpkgs.nixlore.dev> <375564.rc1929888870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375564#discussion_r1932458384
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xan/package.nix b/pkgs/by-name/xa/xan/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  # FIXME: tests fail and I do not have the time to investigate. Temporarily disable
> +  # tests so that we can manually run and test the package for packaging purposes.
> +  doCheck = false;
> +
> +  meta = {
> +    description = "The CSV magician";

Sounds about right, I was hoping to revisit the description later on.
