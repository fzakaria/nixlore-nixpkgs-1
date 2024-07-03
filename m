From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcode-wrapper: allow xcodebuild to fail in version check
Date: Wed, 03 Jul 2024 18:13:49 +0000
Message-ID: <322641.c2206931651@nixpkgs.nixlore.dev>
In-Reply-To: <322641@nixpkgs.nixlore.dev>
References: <322641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322641#issuecomment-2206931651
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I don't see `pipefail` enabled in that `buildCommand`. Where are you getting `pipefail` from there?

Also, I see no such behavior from Xcode 15.1.
