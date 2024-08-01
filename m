From: "kostek001" <kostek001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa Slicer won't open, segmentation fault errors
Date: Thu, 01 Aug 2024 21:12:42 +0000
Message-ID: <328235.c2264003389@nixpkgs.nixlore.dev>
In-Reply-To: <328235@nixpkgs.nixlore.dev>
References: <328235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328235#issuecomment-2264003389
X-GitHub-Login: kostek001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had same problem. After unset `__GLX_VENDOR_LIBRARY_NAME` env variable, prusa-slicer started working.
