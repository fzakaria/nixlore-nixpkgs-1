From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Sun, 12 Jan 2025 18:36:43 +0000
Message-ID: <359680.c2585863526@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2585863526
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > CPU: AMD Ryzen 9 9900X GPU: 7900XTX (i dont know how to check version though)
> > 
> > 
> > You shouldn't have this issue then. Did you follow this? https://github.com/alvr-org/ALVR/wiki/Linux-Troubleshooting#-mandatory-apply-fix-if-not-applied-yet--black-screen-even-when-steamvr-shows-movement-dashboard-not-detecting-launched-alvrsteamvr
> 
> thats why im confused that its not working because i tried that. does steamvr version matter? im on 2.8.8 and i've tried 2.9.5 beta alvr client is 20.11.1 steamvr does correctly detect that the controllers are in my hand and will even swap over to hand tracking

Have you ensured that ALVR is not blocked? I think the file `~/.steam/steam/config/steamvr.vrsettings` lists blocked plugins etc.
