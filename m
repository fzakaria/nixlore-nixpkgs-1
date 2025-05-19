From: "flexiondotorg" <flexiondotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: add missing ffmpeg
Date: Mon, 19 May 2025 11:25:48 +0000
Message-ID: <408685.rc2095492592@nixpkgs.nixlore.dev>
In-Reply-To: <408685.rc2095486749@nixpkgs.nixlore.dev>
References: <408685@nixpkgs.nixlore.dev> <408685.rc2095486749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408685#discussion_r2095492592
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
> @@ -5,6 +5,7 @@
>    python312,
>    nixosTests,
>    fetchurl,
> +  ffmpeg,

Just pushed an update that uses `ffmpeg-headless` :+1:
