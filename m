From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Fri, 11 Apr 2025 16:54:01 +0000
Message-ID: <395615.rc2039929197@nixpkgs.nixlore.dev>
In-Reply-To: <395615.patch.3ec89bbf74ff@nixpkgs.nixlore.dev>
References: <395615@nixpkgs.nixlore.dev> <395615.patch.3ec89bbf74ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395615#discussion_r2039929197
X-GitHub-Login: nyabinary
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

Should this be changed to the COSMIC team now?
