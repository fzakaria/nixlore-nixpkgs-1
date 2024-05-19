From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Sun, 19 May 2024 05:07:35 +0000
Message-ID: <277465.c2119103057@nixpkgs.nixlore.dev>
In-Reply-To: <277465@nixpkgs.nixlore.dev>
References: <277465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277465#issuecomment-2119103057
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tailed the Hydra logs as it was building and it seems that it simply builds incredibly slowly, rather than hanging, on Darwin.

It'd be quite interesting to see if this reproduces locally as well, i.e. if 9.3.0 builds much more slowly than 9.2.6 on Darwin boxes, and if so, what sort of resource usage differences we see.
