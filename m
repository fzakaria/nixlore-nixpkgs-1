From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Fri, 28 Mar 2025 18:19:52 +0000
Message-ID: <393724.c2762111876@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2762111876
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, I built the package on two different builders. This is the diff on diffoscope: https://wolke.mbosch.me/s/88aGwq5p4MxKdsF

hrm, thanks for the check... re-introduced the parallel building for now, let's see if that helps?
