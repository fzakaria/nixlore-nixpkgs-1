From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: init at 1.0.0
Date: Sat, 20 Apr 2024 07:50:42 +0000
Message-ID: <296682.r2013049380@nixpkgs.nixlore.dev>
In-Reply-To: <296682@nixpkgs.nixlore.dev>
References: <296682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296682#pullrequestreview-2013049380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add `runHook` if you override phases. See https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases

Here are `buildPhase` and `installPhase`
