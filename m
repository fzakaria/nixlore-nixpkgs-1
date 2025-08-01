From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Fri, 01 Aug 2025 19:26:56 +0000
Message-ID: <421047.rc2248722974@nixpkgs.nixlore.dev>
In-Reply-To: <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev> <421047.patch.0de77985b71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#discussion_r2248722974
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -224,6 +224,11 @@ rec {
>    # and respect the compatibility matrix at
>    # https://docs.gradle.org/current/userguide/compatibility.html
>  
> +  gradle_9 = gen {
> +    version = "9.0.0-rc-1";
> +    hash = "sha256-UIYDSwZWp5/uB6BM+twQOYSwdayF06IHSGSWcSg74bs=";
> +    defaultJava = jdk23;

Shouldn't this be `jdk21` for long-term-support?
