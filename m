From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 07 Aug 2024 16:00:35 +0000
Message-ID: <308097.c2273811571@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2273811571
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay nvm, this problem does happen on current nixpkgs ALVR - but only when using software decoding.
> 
> Disabling software decoding on this PR's alvr works too!! (not sure why 1st time it didn't work, but welp computers do be like that sometimes)
> 
> Sorry about that lmao

TBH, I encountered all sorts of issues: no image on either SteamVR or the headset, no image on the headset but SteamVR displaying the view... I nuked my SteamVR installation about a dozen times + iterated on this PR, and eventually got the stream working. Honestly could not tell you what fixed the SteamVR side :joy:
