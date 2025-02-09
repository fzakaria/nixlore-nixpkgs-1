From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jefferson: relax cstruct dependency
Date: Sun, 09 Feb 2025 23:36:13 +0000
Message-ID: <380735.c2646655578@nixpkgs.nixlore.dev>
In-Reply-To: <380735@nixpkgs.nixlore.dev>
References: <380735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380735#issuecomment-2646655578
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I successfully tested basic functionality of jefferson and unblob by extracting an example image.

The diffoscope build failure seems to be related to changed import paths between androguard v3.4.0a1 and v4.1.2.
https://github.com/androguard/androguard/blob/v3.4.0a1/androguard/core/bytecodes/apk.py
https://github.com/androguard/androguard/blob/v4.1.2/androguard/core/apk/__init__.py

Androguard was also recently updated in 47c63624b29bdecf74571d082ebb93d6f3de7767 / https://github.com/NixOS/nixpkgs/pull/375144 (same PR you mentioned above)
