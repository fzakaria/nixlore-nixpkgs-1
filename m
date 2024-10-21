From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build failure: `python3Packages.flaks-mail`
Date: Mon, 21 Oct 2024 18:34:29 +0000
Message-ID: <349350.c2427442869@nixpkgs.nixlore.dev>
In-Reply-To: <349350@nixpkgs.nixlore.dev>
References: <349350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349350#issuecomment-2427442869
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @gador, i've seen that your pr has landed on the `nixpkgs-unstable` branch, but i'm still seeing the same tests failure. Any advices?
> 
> thanks in advance!

Hi @0david0mp, as @jackwilsdon has pointed out, it could be that your `module` config is on a different revision than `nixpkgs-unstable` .You could also use the `package` option if your module config is different than current `unstable`, if you wish.
Also, as per https://nixpk.gs/pr-tracker.html?pr=349408 the PR isn't yet in `nixos-unstable`
