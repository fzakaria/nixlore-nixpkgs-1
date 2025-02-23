From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsec: 1.3.6 -> 1.3.7
Date: Sun, 23 Feb 2025 15:18:35 +0000
Message-ID: <381347.c2676918965@nixpkgs.nixlore.dev>
In-Reply-To: <381347@nixpkgs.nixlore.dev>
References: <381347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381347#issuecomment-2676918965
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > A test defined in `passthru.tests` did not pass.
> 
> `xmlsec.passthru.tests` also fails on master cc @B4dM4n

The test fails, because `v1.3.7` (see https://github.com/lsh123/xmlsec/releases/tag/1.3.7) disabled `gcrypt` by default.

It also fails on master, because `v1.3.7` is already merged: cbebd8b37d0a17330bbdb5c85db3bdda490995e4
Not sure why GitHub still shows a diff for this PR, but there are no changes pending.

#384534 fixes the failing test
