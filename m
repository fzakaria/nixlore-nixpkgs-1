From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsreplace: init at 0.0.3
Date: Mon, 29 Jan 2024 03:14:12 +0000
Message-ID: <284660.rc1469034759@nixpkgs.nixlore.dev>
In-Reply-To: <284660.rc1469032742@nixpkgs.nixlore.dev>
References: <284660@nixpkgs.nixlore.dev> <284660.rc1469032742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284660#discussion_r1469034759
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsreplace/package.nix b/pkgs/by-name/qs/qsreplace/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tomnomnom/qsreplace";
> +    description = "Accept URLs on stdin, replace all query string values with a user-supplied value, only output each combination of query string parameters once per host and path.";
> +    mainProgram = "qsreplace";
> +    maintainers = with maintainers; [averagebit];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [fromSource binaryNativeCode];

It's supposed to be a list: https://github.com/NixOS/rfcs/blob/master/rfcs/0089-collect-non-source-package-meta.md#detailed-design
