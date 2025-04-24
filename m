From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.merkuro: calendar segfaults on launch
Date: Thu, 24 Apr 2025 19:33:18 +0000
Message-ID: <400230.c2828663949@nixpkgs.nixlore.dev>
In-Reply-To: <400230@nixpkgs.nixlore.dev>
References: <400230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400230#issuecomment-2828663949
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those look like traces through AOT compiled QML. IIRC the qml engine does not generate symbols for jitted bytecode.

@typedrat can you rename your qml cache folder temporarily and see if it fixes it?

I personally can't reproduce (slightly outdated nixpkgs though)
