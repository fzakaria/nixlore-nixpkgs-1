From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_compat: set rpath during installation; add tests
Date: Thu, 08 May 2025 18:07:50 +0000
Message-ID: <405305.c2863867927@nixpkgs.nixlore.dev>
In-Reply-To: <405305@nixpkgs.nixlore.dev>
References: <405305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405305#issuecomment-2863867927
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rpath things currently cause build failures on darwin, see https://hydra.nixos.org/build/296088873
Do you have a darwin machine to test this?

Tagging ZHF because this is an existing failure: https://github.com/NixOS/nixpkgs/issues/403336
Though i can't test this actually fixes darwin... A darwin build on this PR would be much appreciated!
