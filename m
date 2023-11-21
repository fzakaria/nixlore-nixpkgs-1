From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.torch: choose magma at the expression level
Date: Tue, 21 Nov 2023 10:44:54 +0000
Message-ID: <268746.c1820669057@nixpkgs.nixlore.dev>
In-Reply-To: <268746@nixpkgs.nixlore.dev>
References: <268746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268746#issuecomment-1820669057
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's pretty much what I did: `magma-hip = magma.override. ..` is now a no-op

Yes, just being clear about it because magma = magma-hip as this PR currently stands.
