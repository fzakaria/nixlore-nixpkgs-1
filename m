From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmd: init at 0.1.0
Date: Thu, 30 May 2024 13:33:11 +0000
Message-ID: <315703.rc1620729010@nixpkgs.nixlore.dev>
In-Reply-To: <315703.patch.b191f505bba3@nixpkgs.nixlore.dev>
References: <315703@nixpkgs.nixlore.dev> <315703.patch.b191f505bba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315703#discussion_r1620729010
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmd/package.nix b/pkgs/by-name/pw/pwalarmd/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +      pwalarmd is a command-line (daemon-based) alarm system.
> +      It has extensive configuration and personalization, PulseAudio
> +      and PipeWire support, and supports live configuration changes.
> +    '';
> +    license = lib.licenses.gpl2Only;
> +    platforms = platforms.all;
> +    badPlatforms = platforms.darwin;
> +    maintainers = with maintainers; [ amyipdev ];

`with lib.maintainers;`
