From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hermit-fb: init at 0-unstable-2024-05-01
Date: Fri, 03 Nov 2023 12:21:46 +0000
Message-ID: <265212.rc1381594997@nixpkgs.nixlore.dev>
In-Reply-To: <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
References: <265212@nixpkgs.nixlore.dev> <265212.patch.cd59ae0c53d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265212#discussion_r1381594997
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hermit-fb/package.nix b/pkgs/by-name/he/hermit-fb/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "Hermit launches linux x86_64 programs in a special, hermetically isolated sandbox to control their execution. Hermit translates normal, nondeterministic behavior, into deterministic, repeatable behavior. This can be used for various applications, including replay-debugging, reproducible artifacts, chaos mode concurrency testing and bug analysis";

Can we change this to a one line description, eventually having the complete one in `longDescription` ?
