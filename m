From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-fzf-tab: Fix build on darwin
Date: Wed, 29 Nov 2023 08:28:18 +0000
Message-ID: <270631.c1831433518@nixpkgs.nixlore.dev>
In-Reply-To: <270631@nixpkgs.nixlore.dev>
References: <270631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270631#issuecomment-1831433518
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I understand it, the dynamic lib is an optional performance optimisation, and fzf-tab works fine without out (https://github.com/Aloxaf/fzf-tab/#binary-module). (And I have confirmed by testing that it does work without it).

Right, fzf-tab can work without a dynamic lib (pure shell script). In that case, you can simple download the script or use home-manager zsh-plugin module to source it. The derivation in nixpkgs is to make fzf-tab working with a dynamic library.
