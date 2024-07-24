From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: add option to include submodules.
Date: Wed, 24 Jul 2024 16:05:30 +0000
Message-ID: <321786.c2248393999@nixpkgs.nixlore.dev>
In-Reply-To: <321786@nixpkgs.nixlore.dev>
References: <321786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321786#issuecomment-2248393999
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the `finalAttrs` pattern update in a separate independent change #329438

So now, this PR is even simpler and just introduces the `withSubmodules` option, which is default off (i.e. default behavior as before).
