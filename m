From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetch-cargo-{tarball,vendor}: make cargoRoot argument explicit
Date: Tue, 03 Dec 2024 13:20:24 +0000
Message-ID: <361437.r2475663308@nixpkgs.nixlore.dev>
In-Reply-To: <361437@nixpkgs.nixlore.dev>
References: <361437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361437#pullrequestreview-2475663308
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, moving back to the actual changes of the PR, I would accept the `fetchCargoTarball` change, but not the `fetchCargoVendor` change.

I was explicitly being minimal about the listed names. Would not be happy about changing it.
