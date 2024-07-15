From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiddify: init at 1.5.2
Date: Mon, 15 Jul 2024 06:50:04 +0000
Message-ID: <326367.rc1677375989@nixpkgs.nixlore.dev>
In-Reply-To: <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
References: <326367@nixpkgs.nixlore.dev> <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326367#discussion_r1677375989
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    --prefix LD_LIBRARY_PATH : "$out/app/lib"
> +  '';
> +
> +  gitHashes = {
> +    circle_flags = "sha256-dqORH4yj0jU8r9hP9NTjrlEO0ReHt4wds7BhgRPq57g=";
> +  };
> +
> +  meta = with lib; {

Better to avoid `with lib`
