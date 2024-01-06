From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr: 2.5.8 -> 2.5.10
Date: Sat, 06 Jan 2024 05:23:53 +0000
Message-ID: <278994.c1879557228@nixpkgs.nixlore.dev>
In-Reply-To: <278994@nixpkgs.nixlore.dev>
References: <278994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278994#issuecomment-1879557228
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I removed the old patch because it was included in [the 2.5.9 release](https://github.com/AcademySoftwareFoundation/openexr/commit/310ae8600bea9eb58462ac8ed8dce49d0e4ecf6a)
* I added the new patch based on my knowledge of headerfile changes in GCC 13 and reading the error to know what file was affected. It's also substantially similar to the existing patch. I admittedly didn't look at the filename in the error carefully the first time round, and didn't catch the build error myself as I probably built the wrong output, hence the build issue you encountered initially.
* I'm not willing to contribute code upstream as they require a CLA
