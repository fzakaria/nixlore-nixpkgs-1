From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Fri, 02 May 2025 20:08:58 +0000
Message-ID: <403721.rc2072097707@nixpkgs.nixlore.dev>
In-Reply-To: <403721.patch.a01b51d00b94@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.patch.a01b51d00b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2072097707
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -471,4 +471,4 @@ pkgs/development/interpreters/lfe/      @NixOS/beam
>  pkgs/tools/networking/octodns/ @anthonyroussel
>  
>  # Teleport
> -pkgs/servers/teleport   @arianvp @justinas @sigma @tomberek @freezeboy @techknowlogick @JuliusFreudenberger
> +pkgs/by-name/te/teleport   @arianvp @justinas @sigma @tomberek @freezeboy @techknowlogick @JuliusFreudenberger

I'd recommend just dropping the OWNERS entry entirely. You're all listed on `meta.maintainers`, so you'll always be pinged if there are changes to `teleport`'s derivation.
