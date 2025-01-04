From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Sat, 04 Jan 2025 11:18:02 +0000
Message-ID: <366299.c2571258580@nixpkgs.nixlore.dev>
In-Reply-To: <366299@nixpkgs.nixlore.dev>
References: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299#issuecomment-2571258580
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if this is related to the `stable` Nvidia driver package not actually using the stable driver (recently fixed in #365711). 

@Joshua265 it seems the version you're running is not actual stable release, what happens if you switch to the *real* stable (`production`)?

@calops Which driver are you using?
