From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Mon, 03 Mar 2025 15:29:19 +0000
Message-ID: <385849.c2694772038@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#issuecomment-2694772038
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also added bumping libkiwix to 14.0, which includes its own ICU76 fix, and kiwix to 2.4.1 which is required to match the libkiwix update.

kiwix-tools has a separate release schedule and does not yet support libkiwix 14. https://github.com/kiwix/kiwix-tools/issues/696
