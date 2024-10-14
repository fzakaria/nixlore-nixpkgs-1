From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: create the stdenv team
Date: Mon, 14 Oct 2024 03:15:32 +0000
Message-ID: <347959.rc1798708364@nixpkgs.nixlore.dev>
In-Reply-To: <347959.rc1797506674@nixpkgs.nixlore.dev>
References: <347959@nixpkgs.nixlore.dev> <347959.rc1797506674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347959#discussion_r1798708364
X-GitHub-Login: emilazy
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

It is redundant, unless of course the member leaves the team,
