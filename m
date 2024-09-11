From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Wed, 11 Sep 2024 08:50:12 +0000
Message-ID: <340633.c2343037821@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2343037821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The steam package right now is multiple gigabytes in size and almost as big as the rest of my desktop.

I guess we are then moving all libraries not required for steam out of the small package, so that people that know what they are doing, don't need to download gigabytes of libraries they don't really want.
