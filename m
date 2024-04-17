From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ovn: 23.09.1 -> 24.03.1, ovn-lts: 22.03.5 -> 22.03.7
Date: Wed, 17 Apr 2024 13:40:50 +0000
Message-ID: <294417.c2061290401@nixpkgs.nixlore.dev>
In-Reply-To: <294417@nixpkgs.nixlore.dev>
References: <294417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294417#issuecomment-2061290401
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should backport the lts bump (security), but not the mainline one, since it crosses a major version.
