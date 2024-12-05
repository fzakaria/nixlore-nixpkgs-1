From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-pecl: fix strictDeps
Date: Thu, 05 Dec 2024 08:44:03 +0000
Message-ID: <361855.c2519637339@nixpkgs.nixlore.dev>
In-Reply-To: <361855@nixpkgs.nixlore.dev>
References: <361855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361855#issuecomment-2519637339
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `rrd` was a fallout from my change. I pushed a fix. The others are compilation errors, probably because of Clang.
