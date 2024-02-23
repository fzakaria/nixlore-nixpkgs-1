From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Fri, 23 Feb 2024 20:10:43 +0000
Message-ID: <283878.rc1501122386@nixpkgs.nixlore.dev>
In-Reply-To: <283878.rc1501104387@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev> <283878.rc1501104387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#discussion_r1501122386
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/single-file-cli/package.nix b/pkgs/by-name/si/single-file-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    kill $pid
> +    wait
> +
> +    runHook postCheck
> +  '';
> +
> +  meta = {

Thanks!
