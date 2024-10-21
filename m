From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Mon, 21 Oct 2024 00:48:05 +0000
Message-ID: <349841.c2425339116@nixpkgs.nixlore.dev>
In-Reply-To: <349841@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#issuecomment-2425339116
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a patch of [XOptions/xoptions.cpp](https://github.com/horsicq/XOptions/blob/a759f1274d8767a778eaa83ed47dd95d5957747d/xoptions.cpp#L1790) in the `XOptions::getApplicationDataPath()` function is required, there are hard-coded paths referencing `/usr` in there.
