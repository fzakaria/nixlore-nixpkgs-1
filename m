From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Sat, 15 Feb 2025 11:23:37 +0000
Message-ID: <381862.c2660877830@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2660877830
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a night's sleep, I feel like highlighting one more point: one appeal I see in this proposal is that with a separate repository we'd be better incentivized to relax the dependency of Nixpkgs on `lib` (NB: direction reversed wrt previous comments) as well. Namely we'd have to stop assuming that `pkgs` and `nixos` are used with the one revision of `lib`, maybe introduce separate semvers for `pkgs` and `lib`, because they can advance at different paces. I find this desirable. That said, I still don't think the split-off is a way to achieve, an extended CI is (same applies to mixing nixpkgs versions for pkgs and nixos)
