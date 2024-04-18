From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-04-12
Date: Thu, 18 Apr 2024 08:21:01 +0000
Message-ID: <303527.c2063303305@nixpkgs.nixlore.dev>
In-Reply-To: <303527@nixpkgs.nixlore.dev>
References: <303527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303527#issuecomment-2063303305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I had searched but skipped this PR based on title.

Yes, updating `coffea` was the original intent. We are quite stuck on this though as there is no clear way of running the tests without running into a circular dependency problem with `dask-expr`.
