From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: 0.81.1 -> 0.82.0
Date: Tue, 29 Oct 2024 18:45:08 +0000
Message-ID: <352069.c2445070670@nixpkgs.nixlore.dev>
In-Reply-To: <352069@nixpkgs.nixlore.dev>
References: <352069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352069#issuecomment-2445070670
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, the update broke the build due to a script `get-version.sh` trying to get the git hash. So I made a patch to remove it from meson.build
