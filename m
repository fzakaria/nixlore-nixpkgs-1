From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport: modernize
Date: Fri, 02 May 2025 20:37:21 +0000
Message-ID: <403721.rc2072125070@nixpkgs.nixlore.dev>
In-Reply-To: <403721.rc2072097707@nixpkgs.nixlore.dev>
References: <403721@nixpkgs.nixlore.dev> <403721.rc2072097707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403721#discussion_r2072125070
X-GitHub-Login: JuliusFreudenberger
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

Please have a look at #402335 for this.
