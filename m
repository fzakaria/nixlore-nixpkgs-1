From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meson: remove unnecessary stuff
Date: Sun, 02 Mar 2025 20:03:11 +0000
Message-ID: <373812.c2692882636@nixpkgs.nixlore.dev>
In-Reply-To: <373812@nixpkgs.nixlore.dev>
References: <373812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373812#issuecomment-2692882636
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @paparodeo, I'm surprised pbzx wouldn't be needed by the stdenv, isn't that what we use to extract the SDK anymore?

it is possible I was misinterpreting what stage1Packages was doing. pbzx is used by the bootstrap as it is in stdenv requisites tho I was just removing various packages from stage1Packages and observing which ones didn't trigger a rebuild when removed.
