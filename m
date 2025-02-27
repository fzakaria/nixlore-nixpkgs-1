From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.systemdunitparser: init at 0.3
Date: Thu, 27 Feb 2025 15:08:57 +0000
Message-ID: <385337.rc1973788127@nixpkgs.nixlore.dev>
In-Reply-To: <385337.patch.ee33650a84c1@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev> <385337.patch.ee33650a84c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337#discussion_r1973788127
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systemdunitparser/default.nix b/pkgs/development/python-modules/systemdunitparser/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "SystemdUnitParser is an extension to Python's configparser.RawConfigParser to properly parse systemd unit files";
> +    homepage = "https://github.com/sgallagher/systemdunitparser";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ malik ];
> +    mainProgram = "systemdunitparser";

There're no executables in this module
```suggestion
```
