From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 15 Dec 2024 17:47:37 +0000
Message-ID: <357976.rc1885785597@nixpkgs.nixlore.dev>
In-Reply-To: <357976.rc1885728421@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.rc1885728421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1885785597
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "Piper text-to-speech voice manager for use with Speech Dispatcher";
> +    homepage = "https://github.com/Elleo/pied";
> +    changelog = "https://github.com/Elleo/pied/releases/tag/${src.tag}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "pied";
> +  };

Done
