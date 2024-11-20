From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Wed, 20 Nov 2024 20:45:03 +0000
Message-ID: <333806.c2489509785@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2489509785
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am experiencing this same exact issue using `Heroic Games Launcher`. I'm gonna try out `Lutris` now, to see if that fixes it, but is it possible to migrate these fixes over there as well?

Yes. Those fixes should be ported to Heroic Games Launcher as well. You can give it a try to see if it works, but from looking at the code, the needed xorg packages are missing from the Heroic FHS.
