From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add darwin support
Date: Thu, 23 May 2024 21:25:37 +0000
Message-ID: <313797.c2128044377@nixpkgs.nixlore.dev>
In-Reply-To: <313797@nixpkgs.nixlore.dev>
References: <313797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313797#issuecomment-2128044377
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've explicitly disabled code signing with the `CSC_IDENTITY_AUTO_DISCOVERY` env var from https://www.electron.build/code-signing.html#how-to-disable-code-signing-during-the-build-process-on-macos, which *should* fix this
