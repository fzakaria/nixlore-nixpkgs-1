From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf4: 4.2.15 -> 4.3.0
Date: Wed, 27 Nov 2024 05:57:13 +0000
Message-ID: <359497.c2502946570@nixpkgs.nixlore.dev>
In-Reply-To: <359497@nixpkgs.nixlore.dev>
References: <359497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359497#issuecomment-2502946570
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now we don’t do that.

(We should probably patch out [these lines](https://github.com/HDFGroup/hdf4/blob/dfc5bb8da48f78af29603b82ed9519cb58e3e351/config/cmake/HDFMacros.cmake#L458-L463), but it’s the same with or without that change.)
