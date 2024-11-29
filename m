From: "IamTheCarl" <IamTheCarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Fri, 29 Nov 2024 17:26:00 +0000
Message-ID: <349053.c2508185844@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2508185844
X-GitHub-Login: IamTheCarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not have v4l-utils installed, however I do find it interesting that now two of the packages discovered to cause this problem have something to do with video capture. I am wondering if there is a common dependency between those two (I could see obs depending on v4l in general) causing the issue. Searching through the dependency tree manually, I didn't find v4l-utils in obs-vkcapture's dependencies, but my search wasn't exhaustive.

v4l-utils has a dependency on libjpeg, which I did find on my system. I didn't find any of v4l-utils' other dependencies on my system.
