From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okonomiyaki: Mark as broken on Python 3.12
Date: Sun, 26 May 2024 01:05:23 +0000
Message-ID: <314561.c2131856450@nixpkgs.nixlore.dev>
In-Reply-To: <314561@nixpkgs.nixlore.dev>
References: <314561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314561#issuecomment-2131856450
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> some due to deprecated unittest.assertRaisesRegexP and some for other reasons.

Is it just a problem with the test code? Or is it also a problem with the library itself?
If only the test code is incompatible with python312, then I would suggest disabling the test.
