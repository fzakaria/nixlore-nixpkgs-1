From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 27 Dec 2024 21:29:40 +0000
Message-ID: <360151.c2564043856@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2564043856
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hadilq you can override pkgs specialArg (used [here](https://github.com/cachix/devenv/blob/991abff153b995192bf36655394246fc97ba8627/src/modules/integrations/android.nix#L6)) by following the instructions on how to use [devenv with flakes](https://devenv.sh/guides/using-with-flakes/) and setting pkgs argument in call to mkShell to one based on this PR
