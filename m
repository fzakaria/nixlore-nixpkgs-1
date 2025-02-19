From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/pathWith: keep old typename, to avoid downstream breakage in
Date: Wed, 19 Feb 2025 05:24:17 +0000
Message-ID: <383234.c2667539800@nixpkgs.nixlore.dev>
In-Reply-To: <383234@nixpkgs.nixlore.dev>
References: <383234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383234#issuecomment-2667539800
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just so I can learn, what exactly broke: stuff in nixpkgs? Or third party repos that use nixpkgs?

Yeah third party stuff. The problem is essentially that it is not strictly defined what attributes are meant as public api.
I think `type.name` should belong to the public api if we manage to define the borders at some time.
