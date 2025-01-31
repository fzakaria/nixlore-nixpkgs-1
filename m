From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Fri, 31 Jan 2025 23:15:53 +0000
Message-ID: <374312.rc1938079328@nixpkgs.nixlore.dev>
In-Reply-To: <374312.rc1938035220@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.rc1938035220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1938079328
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    find $out -type l ! -exec test -e {} \; -delete
> +
> +    runHook postFixup
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/hoarder-app/hoarder";
> +    description = "A self-hostable bookmark-everything app with a touch of AI for the data hoarders out there";

Fixed
