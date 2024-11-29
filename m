From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x265: 3.6 -> 4.1
Date: Fri, 29 Nov 2024 13:18:16 +0000
Message-ID: <360117.c2507805619@nixpkgs.nixlore.dev>
In-Reply-To: <360117@nixpkgs.nixlore.dev>
References: <360117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360117#issuecomment-2507805619
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, please also turn on the CMake options:
- `ENABLE_ALPHA`
- `ENABLE_MULTIVIEW`
- `ENABLE_SCC_EXT`

These are new features in this update which are disabled by default for…some reason? If I had to guess, it's code size (most people will not use these features ever). Unless x265's devs explicitly advise against enabling them, it's probably a good idea to enable them for the full featureset.
