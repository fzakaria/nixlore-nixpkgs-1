From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 19:03:49 +0000
Message-ID: <321828.c2185271826@nixpkgs.nixlore.dev>
In-Reply-To: <321828@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#issuecomment-2185271826
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i did switch to the discussed `lib.mkDefault` without adding an option and rebased on top of master, lets check if the tests still fail. 

edit:
Okay still failing, but not due to this PR, as nixos-unstable fails on the same reason.

https://hydra.nixos.org/build/263945225/nixlog/2
