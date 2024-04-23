From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: don't default to obsolete setup-hooks
Date: Tue, 23 Apr 2024 08:47:13 +0000
Message-ID: <306113.r2016635535@nixpkgs.nixlore.dev>
In-Reply-To: <306113@nixpkgs.nixlore.dev>
References: <306113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306113#pullrequestreview-2016635535
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks. I'm actually surprised these were evaluated. I was expecting the rhs of `?` to never get evaluated as long  as the lhs is present in one of the callPackage scopes

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
