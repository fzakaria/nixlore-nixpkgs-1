From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clickhouse
Date: Tue, 05 Nov 2024 18:09:11 +0000
Message-ID: <353775.c2457853201@nixpkgs.nixlore.dev>
In-Reply-To: <353775@nixpkgs.nixlore.dev>
References: <353775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353775#issuecomment-2457853201
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ClickHouse/ClickHouse/pull/46803

Was this missed simply because both maintainers pcs and hydra are modern enough? Is it the same situation on x86_64 where checks for eg. sse4_2 pass but then it's removed by our toolchain wrappers anyway to enforce x86-64-v1?
