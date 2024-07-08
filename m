From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 03:33:35 +0000
Message-ID: <324124.c2212926056@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2212926056
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that `installCheckPhase` runs post-install and is more useful for the reasons mentioned.

The frustrating thing here is, that we simplified the lingo to `build-system` and `dependencies`, only to move from `checkInputs` to `nativeCheckInputs`, and now to `nativeInstallCheckInputs`. I get that all of these bits and pieces have meaning, but we'll be dealing with the resulting churn for the next two releases at least.

And then there is the matter of https://github.com/nix-community/nix-init/pull/419 :melting_face:
