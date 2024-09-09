From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: package from source
Date: Mon, 09 Sep 2024 22:04:25 +0000
Message-ID: <340829.c2339235138@nixpkgs.nixlore.dev>
In-Reply-To: <340829@nixpkgs.nixlore.dev>
References: <340829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340829#issuecomment-2339235138
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tested, everything seems to be working fine!
> 
> I would add a test that checks that this package has the same version as the daemon to keep compatibility

This package is inheriting the `mullvad` package's `version` and `src`, so they should always be in sync.
