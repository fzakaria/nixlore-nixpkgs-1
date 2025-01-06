From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Mon, 06 Jan 2025 20:19:37 +0000
Message-ID: <362006.rc1904598314@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1870924252@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1870924252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1904598314
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LUCI services and tools in Go";
> +    homepage = "https://chromium.googlesource.com/infra/luci/luci-go/";
> +    changelog = "https://chromium.googlesource.com/infra/luci/luci-go/+log?s=${commit}";
> +    license = with licenses; [ asl20 ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ gm6k ];

@SigmaSquadron I tagged you by accident due to accessing labels on this PR. My apologies for that.

Anyway, thanks a lot for clearing this up, which has confused me for a while. I'm pretty sure it wasn't you suggesting the opposite, but I did see such suggestions in reviews for other PRs.

Quantitatively, the phasing out of "meta = with lib" seems rather marginal, so it might reduce confusion to document that decision somewhere:

![plot](https://github.com/user-attachments/assets/dc7b8c27-3b8d-4ace-87df-ebcdb5cfe31e)
