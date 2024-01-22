From: "RobbieBuxton" <RobbieBuxton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: use cuda and blas properly
Date: Mon, 22 Jan 2024 11:46:52 +0000
Message-ID: <279927.c1903835452@nixpkgs.nixlore.dev>
In-Reply-To: <279927@nixpkgs.nixlore.dev>
References: <279927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279927#issuecomment-1903835452
X-GitHub-Login: RobbieBuxton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You also mentioned [#273665 (comment)](https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423345518) that it might be worth splitting cuda packages up into .lib, .dev and .static and I just wanted to double check that is still the case?
> 
> Yes, cf the linked issue
> 
> > I just saw other packages examples doing it during my research and thought it was the expected pattern, happy to remove it if it's expensive.
> 
> No, it a necessity created by upstream build scripts (e.g. expecting all cuda libraries in the same merged directory)

Sounds good, I'll add those changes tonight.
