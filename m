From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Mon, 25 Mar 2024 15:09:15 +0000
Message-ID: <294933.c2018228761@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2018228761
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rPackages tree has been bumped (https://github.com/NixOS/nixpkgs/pull/298837) so I guess this PR should get updated to reflect arrow’s update as well. I guess {arrow} should build, since version 15 has been released and is now in sync with arrow-cpp, but probably we should adopt your approach here as it would avoid a desync sometime in the future. What do you think?
