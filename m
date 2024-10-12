From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Sat, 12 Oct 2024 00:21:45 +0000
Message-ID: <347959.rc1797506674@nixpkgs.nixlore.dev>
In-Reply-To: <347959.patch.4aa8864c1ef8@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.patch.4aa8864c1ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1797506674
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/OWNERS b/ci/OWNERS
> @@ -27,7 +27,7 @@
>  
>  # Libraries
>  /lib                        @infinisil
> -/lib/systems                @alyssais @ericson2314
> +/lib/systems                @alyssais @ericson2314 @NixOS/stdenv

CC @alyssais @Ericson2314 on this one. Is it redundant to have a member of the stdenv team mentioned while also mentioning the stdenv team itself?
