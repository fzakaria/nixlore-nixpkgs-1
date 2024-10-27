From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 27 Oct 2024 12:38:33 +0000
Message-ID: <308097.c2439999606@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2439999606
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe someone could try these changes and play around with it? [eyJhb@ff18c1b](https://github.com/eyJhb/nixpkgs/commit/ff18c1bfa498c6a79fb3ea5207678bc79be44e45)

I was going to try it rn but SteamVR crashed and now its settings window won’t show up for me to enable the alvr plugin again and test this lmao. Any ways to force it to disable safe mode like from terminal or something?

Edit: nvm, that’s working now after uninstalling and installing steamvr again. Still can’t get it to work tho (no matter the alvr derivation, even on software encoding that used to work before), SteamVR is broken and giving an error when started through ALVR now.
