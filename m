From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpprobe: init at 0.7.2
Date: Sat, 05 Jul 2025 12:00:02 +0000
Message-ID: <422693.rc2187165563@nixpkgs.nixlore.dev>
In-Reply-To: <422693.patch.940e7eb9ff8e@nixpkgs.nixlore.dev>
References: <422693@nixpkgs.nixlore.dev> <422693.patch.940e7eb9ff8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422693#discussion_r2187165563
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  vendorHash = "sha256-KV6Ss0fN3xwm5Id7MAHMUjq9TsQbaInLjd5xcLKGX6U=";
> +
> +  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X=github.com/Chocapikk/wpprobe/internal/utils.Version=v${version}"

Can we also check version by https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook?
