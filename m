From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix permissions for some collectors
Date: Tue, 10 Sep 2024 23:30:31 +0000
Message-ID: <340073.c2342334828@nixpkgs.nixlore.dev>
In-Reply-To: <340073@nixpkgs.nixlore.dev>
References: <340073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340073#issuecomment-2342334828
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running commit c7b89e5069fa2f34634059ae00ddf14dc6dd5eb4 on my devices with no issues but found a S.M.A.R.T. bug upstream.

**Edit:** Was missing `CapabilityBoundingSet=CAP_SYS_RAWIO`
