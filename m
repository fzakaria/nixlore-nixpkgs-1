From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove with lib Part 2
Date: Tue, 03 Jun 2025 13:44:40 +0000
Message-ID: <413589.rc2123874731@nixpkgs.nixlore.dev>
In-Reply-To: <413589.patch.e61bb30305ea@nixpkgs.nixlore.dev>
References: <413589@nixpkgs.nixlore.dev> <413589.patch.e61bb30305ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413589#discussion_r2123874731
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fierce/package.nix b/pkgs/by-name/fi/fierce/package.nix
> @@ -27,12 +27,12 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +  meta = {
>      description = "DNS reconnaissance tool for locating non-contiguous IP space";
>      homepage = "https://github.com/mschwager/fierce";
>      changelog = "https://github.com/mschwager/fierce/blob/${version}/CHANGELOG.md";
> -    license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ c0bw3b ];
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ c0bw3b ];

this is fine
