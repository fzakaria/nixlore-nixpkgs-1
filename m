From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: 3.2.3 -> 3.2.4
Date: Thu, 17 Oct 2024 21:21:33 +0000
Message-ID: <349219.rc1805447453@nixpkgs.nixlore.dev>
In-Reply-To: <349219.rc1804285799@nixpkgs.nixlore.dev>
References: <349219@nixpkgs.nixlore.dev> <349219.rc1804285799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349219#discussion_r1805447453
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
> @@ -35,8 +35,8 @@ let
>      eigen3 = fetchFromGitLab {
>        owner = "libeigen";
>        repo = "eigen";
> -      rev = "f33af052e0e60d4aa367328e7d9dffc9dedca6d8";
> -      hash = "sha256-93I6MFIZ8tvdwTmiMihOaVVCdkWOTvXWZ5vYXzsMP+Q=";
> +      rev = "b396a6fbb2e173f52edb3360485dedf3389ef830";
> +      hash = "sha256-UroGjERR5TW9KbyLwR/NBpytXrW1tHfu6ZvQPngROq4=";

> I'd usually agree, but see https://github.com/google-deepmind/mujoco/issues/1137#issuecomment-1781811178.

That is a common argument but it's [hard to support](https://discourse.nixos.org/t/pre-rfc-gradual-transition-of-nixos-x86-64-baseline-to-x86-64-v3-with-an-intermediate-step-to-x86-64-v2/35924/59) (i.e. we might be getting dramatic but statistically insignificant differences in performance just by using different toolchains already, and we're not even measuring) and missing the context that in nixpkgs the output binaries are not the product...

> none of us have the time currently...

yeah...
