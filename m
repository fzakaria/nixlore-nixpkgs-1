From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Fri, 11 Apr 2025 18:44:59 +0000
Message-ID: <395615.rc2040113806@nixpkgs.nixlore.dev>
In-Reply-To: <395615.rc2039929197@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev> <395615.rc2039929197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615#discussion_r2040113806
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    };
> +  };
> +
> +  meta = {
> +    description = "Unofficial alternative sessions for COSMIC Desktop";
> +    homepage = "https://github.com/drakulix/cosmic-ext-extra-sessions";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ HeitorAugustoLN ];

Don't think so, since it is an unofficial package
