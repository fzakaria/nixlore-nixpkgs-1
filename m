From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watchyourlan: init at 2.0.4
Date: Sun, 01 Sep 2024 20:58:01 +0000
Message-ID: <338842.rc1740193184@nixpkgs.nixlore.dev>
In-Reply-To: <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
References: <338842@nixpkgs.nixlore.dev> <338842.patch.4cf5ec3046b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338842#discussion_r1740193184
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/watchyourlan/package.nix b/pkgs/by-name/wa/watchyourlan/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  vendorHash = "sha256-+7CMubbCrl+DsGmN9/2jCQ6zLDKvjJ6PdJx8iI1vKOQ=";
> +
> +  src = fetchFromGitHub {
> +    owner = "aceberg";
> +    repo = "WatchYourLAN";
> +    rev = version;
> +    hash = "sha256-Z4UitJKWZXGypNJ737DQNGuyDXIbyT7a1wOSc6N2s1k=";
> +

```suggestion

   ldflags = [ "-s" "-w" ];

```

suggesting this to remove debugging info which shrinks the binary - but it's not officially mentioned anywhere in nixkpgs so consider this non-blocking
