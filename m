From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle fetchDeps is platform-dependent
Date: Mon, 16 Dec 2024 10:41:38 +0000
Message-ID: <365375.c2545225463@nixpkgs.nixlore.dev>
In-Reply-To: <365375@nixpkgs.nixlore.dev>
References: <365375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365375#issuecomment-2545225463
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this correctly: given the way mitm-cache works, the `deps.json` cannot be populated with platform-dependent dependencies without actually running the build on all supported platforms?

So, in the case of keyboard-layout-editor, we’d need to collect `deps.json` on all platforms and somehow merge it?
