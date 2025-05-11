From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wfview: init at 2.10, {libsForQt5,kdePackages}.qcustomplot: init at 2.1.1
Date: Sun, 11 May 2025 22:45:16 +0000
Message-ID: <404699.rc2083640283@nixpkgs.nixlore.dev>
In-Reply-To: <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
References: <404699@nixpkgs.nixlore.dev> <404699.patch.9d500f45ea13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404699#discussion_r2083640283
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wf/wfview/package.nix b/pkgs/by-name/wf/wfview/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  buildInputs = (
> +    [
> +      eigen
> +      hidapi
> +      libopus
> +      libpulseaudio

I don't think PulseAudio is actually used on darwin, though?
