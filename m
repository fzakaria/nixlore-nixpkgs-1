From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Thu, 04 Jul 2024 16:15:27 +0000
Message-ID: <315409.rc1665892059@nixpkgs.nixlore.dev>
In-Reply-To: <315409.rc1665871006@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev> <315409.rc1665871006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#discussion_r1665892059
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ossia-score/package.nix b/pkgs/by-name/os/ossia-score/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    avahi
> +    avahi-compat
> +    bluez
> +    ffmpeg
> +    fftw
> +    flac
> +    fmt
> +    git

Ah true,sorry I don't know exactly what the difference between these two keys is and just put it where it was needed to fix the build
