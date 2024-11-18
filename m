From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Mon, 18 Nov 2024 04:31:31 +0000
Message-ID: <356831.c2481929761@nixpkgs.nixlore.dev>
In-Reply-To: <356831@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#issuecomment-2481929761
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have mixed feelings about the multi-versions. I think I might change to a single version and then add an option so the user can override the version downloaded via mpm (this is what mathematica does). Will move to `by-name` if I go down this route.
