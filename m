From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Tue, 04 Mar 2025 17:02:15 +0000
Message-ID: <385849.c2698347390@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#issuecomment-2698347390
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised it got merged as is, but likely the reason is that all of the included packages were already broken after the ICU default version bump. So this does update all except for tools to now build. But you're correct that tools could be bumped to a pre-release (which desktop had been prior to this merge).
