From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Fri, 11 Apr 2025 16:55:32 +0000
Message-ID: <395615.rc2039931746@nixpkgs.nixlore.dev>
In-Reply-To: <395615.patch.cf662074dedc@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev> <395615.patch.cf662074dedc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615#discussion_r2039931746
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix b/pkgs/by-name/co/cosmic-ext-alternative-startup/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Alternative entry point for COSMIC session compositor IPC interface";
> +    homepage = "https://github.com/Drakulix/cosmic-ext-alternative-startup";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "cosmic-ext-alternative-startup";
> +    maintainers = with lib.maintainers; [ HeitorAugustoLN ];

Same here. (Should this be changed to the COSMIC team now?)
