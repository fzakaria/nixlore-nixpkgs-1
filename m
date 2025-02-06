From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbreak tts
Date: Thu, 06 Feb 2025 14:25:11 +0000
Message-ID: <366756.rc1944819101@nixpkgs.nixlore.dev>
In-Reply-To: <366756.patch.4cc13ba7c87d@nixpkgs.nixlore.dev>
References: <366756@nixpkgs.nixlore.dev> <366756.patch.4cc13ba7c87d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366756#discussion_r1944819101
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
> @@ -197,11 +189,11 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    changelog = "https://github.com/coqui-ai/TTS/releases/tag/v${version}";
> +    homepage = "https://github.com/idiap/coqui-ai-TTS";
> +    changelog = "https://github.com/idiap/coqui-ai-TTS/releases/tag/v${version}";
>      description = "Deep learning toolkit for Text-to-Speech, battle-tested in research and production";
>      license = licenses.mpl20;
>      maintainers = teams.tts.members;
> -    broken = true; # added 2024-04-08
> +    broken = false;

I thought this line should be removed?
