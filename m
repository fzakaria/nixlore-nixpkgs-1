From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 11:39:10 +0000
Message-ID: <415209.rc2137660426@nixpkgs.nixlore.dev>
In-Reply-To: <415209.rc2137654348@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.rc2137654348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2137660426
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = {
> +    description = "Xbox 360 Emulator Research Project";
> +    homepage = "https://github.com/xenia-canary/xenia-canary";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ tuxy ];
> +    mainProgram = "xenia-canary";

Don't worry, I caught that mistake as well. Working on a commit, also fixing a few desktop launcher issues :) I'll try not making as many mistakes next time :sweat_smile:
