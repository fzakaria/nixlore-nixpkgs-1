From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Mon, 11 Nov 2024 13:36:36 +0000
Message-ID: <332703.c2468199719@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2468199719
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this mean that we always need to set both variables?
> 
> You are correct. My mistake. Currently both variables need to be set otherwise it errors. I've put in a PR which would change this so only `defaultGuiType` needs to be set by the user. IMHO this simplifies the user experience without any untoward downsides that I can see.

Is it not possible to automate the gui type?
