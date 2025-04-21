From: "biodranik" <biodranik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] cmake: 3.31.7 -> 4.1.1
Date: Mon, 21 Apr 2025 19:53:17 +0000
Message-ID: <394444.c2819372382@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444#issuecomment-2819372382
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I've integrated the use of `lib.cmakeFeature` and updated toml11 to a fresher version, which already declares min cmake 3.5

> I do think that it makes sense to just update it in‐place and deal with the fallout, though; better to move the ecosystem forward when we can.

IMO it is the best approach. How can I reproduce/check which packages may fail due to incompatibility with cmake 4? I discovered only two of them and already fixed them in this PR.
