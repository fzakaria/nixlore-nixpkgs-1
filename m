From: "kmogged" <kmogged@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buckets: init at 0.71.1
Date: Thu, 11 Jan 2024 04:50:36 +0000
Message-ID: <278182.c1886239115@nixpkgs.nixlore.dev>
In-Reply-To: <278182@nixpkgs.nixlore.dev>
References: <278182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278182#issuecomment-1886239115
X-GitHub-Login: kmogged
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can build but I can't run the resulting application on a x86_64 manjaro.
> Also I saw that they also provide a .deb package. Is there a reason you prefered the AppImage variant?

Great observations @bachp 
What kind of error message was displayed for Manjaro or was there none? When I get a chance I will also spin up Manjaro and test for myself.

As far as using AppImage to build from I believe it was easier at the time. I've been running previous and this version without too many issues for some time now. The way Nix handles AppImage is that the source of the AppImage archive is unpacked. Not terribly different than .deb except for the dependencies also being shipped with the AppImage.

That being said, I'm building and running the newly released Buckets from the AppImage and noticing a strange behavior with the application not opening the first time it's started. Opening the application a second time finally starts the app, so I am considering taking the .deb file and creating a build from that, but that would be the newer version and not this one.
