From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libjaylink: 0.3.1 -> 0.4
Date: Fri, 07 Feb 2025 10:17:38 +0000
Message-ID: <379195.rc1946297838@nixpkgs.nixlore.dev>
In-Reply-To: <379195.rc1942291771@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev> <379195.rc1942291771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195#discussion_r1946297838
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    install -Dm644 contrib/99-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules
> +    install -Dm644 contrib/60-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules

Or actually, I'm not sure what order we load them in since we discard the number upstream uses, so it might not be a regression, but still valid feedback and relevant to the PR.
