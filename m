From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] rPackages.RQuantLib: Fix quantlib
Date: Thu, 29 Feb 2024 20:52:55 +0000
Message-ID: <292029.c1971941293@nixpkgs.nixlore.dev>
In-Reply-To: <292029@nixpkgs.nixlore.dev>
References: <292029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292029#issuecomment-1971941293
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be 2, actually: rquantlib  and rPackages.RQuantLib. But for the latter, I have two alternative solutions: ugly substituteInPlace, or beautiful package upgrade. I leave it to you and @jbedo to decide which one you prefer :) Once you decide, I can roll back the change, or squas it down to a single commit.
