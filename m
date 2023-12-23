From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidyPackages.mopidy-ytmusic: relax client libraries versions
Date: Sat, 23 Dec 2023 16:04:20 +0000
Message-ID: <273613.c1868321484@nixpkgs.nixlore.dev>
In-Reply-To: <273613@nixpkgs.nixlore.dev>
References: <273613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273613#issuecomment-1868321484
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel there's a reason that mopidy-ytmusic has [specified a dependency](https://github.com/OzymandiasTheGreat/mopidy-ytmusic/blob/fc0a029919e662474e8dcbe188280abb954f4a91/requirements.txt#L46) on an older version of ytmusicapi, and so upgrading the dependency to a new major version is not expected to work correctly. Can't the python library be configured to install the specified version instead of the latest version?
