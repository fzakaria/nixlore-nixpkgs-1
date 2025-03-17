From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Mon, 17 Mar 2025 23:43:06 +0000
Message-ID: <389441.rc1999864618@nixpkgs.nixlore.dev>
In-Reply-To: <389441.rc1997656086@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.rc1997656086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r1999864618
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libpulseaudio
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    pulsectl
> +    pygobject3
> +  ];
> +

Made those changes, though I often run into completely unrelated merge conflicts when squashing commits for PRs on nixpkgs. Would be great if you could provide links for manuals/guides regarding the same.

Thanks
