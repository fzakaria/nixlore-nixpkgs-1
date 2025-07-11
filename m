From: "Chocapikk" <Chocapikk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpprobe: init at 0.7.2
Date: Fri, 11 Jul 2025 17:52:05 +0000
Message-ID: <422693.rc2201442959@nixpkgs.nixlore.dev>
In-Reply-To: <422693.rc2187165563@nixpkgs.nixlore.dev>
References: <422693@nixpkgs.nixlore.dev> <422693.rc2187165563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422693#discussion_r2201442959
X-GitHub-Login: Chocapikk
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

> There is an issue with `-v`, see [Chocapikk/wpprobe#12](https://github.com/Chocapikk/wpprobe/issues/12)

Fixed
