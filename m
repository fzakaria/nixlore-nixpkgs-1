From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Wed, 01 Oct 2025 11:30:30 +0000
Message-ID: <413345.c3355893720@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3355893720
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eveeifyeve You could make them conditional in the same module. So have `synergy.package = pkgs.deskflow`/`synergy.package = pkgs.input-leap`, but I would personally keep these modules separate, with a core shared 'base'.

Barrier is removed from Nixpkgs now anyway, so that's one less for you to focus on. Synergy and Input Leap (not inputflow, not sure where you got that name from), are downstreams of Deskflow.`
