From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Thu, 11 Sep 2025 19:57:56 +0000
Message-ID: <394444.c3282437750@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-3282437750
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve pushed the patch version bump, my amendments to the patches, and the easy fixes for packages I’ve had trouble building along the way. Further fixes in https://github.com/NixOS/nixpkgs/pull/441569, https://github.com/NixOS/nixpkgs/pull/441576, and probably more to come.

I’ve split out the `fixCmakeFiles`‐dropping work into https://github.com/NixOS/nixpkgs/pull/442167, as it is also very large. That will need some additional review and verification, but I’m hoping we can land these in the next cycle.
