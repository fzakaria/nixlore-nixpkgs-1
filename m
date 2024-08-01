From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prusa Slicer won't open, segmentation fault errors
Date: Thu, 01 Aug 2024 23:26:35 +0000
Message-ID: <328235.c2264198184@nixpkgs.nixlore.dev>
In-Reply-To: <328235@nixpkgs.nixlore.dev>
References: <328235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328235#issuecomment-2264198184
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, I did some testing earlier this week and found that `__GLX_VENDOR_LIBRARY_NAME` to null made PrusaSlicer function again
