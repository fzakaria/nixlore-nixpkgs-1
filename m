From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminusdb: init at 12.0.2
Date: Tue, 20 Jan 2026 19:19:17 +0000
Message-ID: <303209.c3774546543@nixpkgs.nixlore.dev>
In-Reply-To: <303209@nixpkgs.nixlore.dev>
References: <303209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303209#issuecomment-3774546543
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be cool if we could upstream some of the patches or the lock file.

I've submitted patches upstream, hopefully they'll be in next release. Also switched to `rustPlatform.fetchCargoVendor` to avoid having to vendor the `Cargo.lock`.
