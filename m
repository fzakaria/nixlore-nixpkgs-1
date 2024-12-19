From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] quiqr: init at 0.19.0
Date: Thu, 19 Dec 2024 23:14:20 +0000
Message-ID: <366501.rc1893251257@nixpkgs.nixlore.dev>
In-Reply-To: <366501.r2516400357@nixpkgs.nixlore.dev>
References: <366501@nixpkgs.nixlore.dev> <366501.r2516400357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366501#discussion_r1893251257
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quiqr/package.nix b/pkgs/by-name/qu/quiqr/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "Offline CMS with a Hugo Engine";
> +    homepage = "https://github.com/quiqr/quiqr-desktop";
> +    downloadPage = "https://github.com/quiqr/quiqr-desktop/releases";
> +    license = lib.licenses.mit;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ mipmip ];

You should add yourself to the maintainers list in a commit preceeding this one, with title `maintainers: add mipmip`
