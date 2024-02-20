From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 20 Feb 2024 05:26:42 +0000
Message-ID: <286522.c1953510094@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1953510094
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 one of the major improvements in Plasma 6 is Qt 6 having support for the fractional scaling protocol. I wonder whether we can apply patches for [HighDpiScaleFactorRoundingPolicy](https://doc.qt.io/qt-5/qguiapplication.html#setHighDpiScaleFactorRoundingPolicy) to support it? Right now setting the policy (which e.g. is done by tdesktop) results in fractional scaling protocol support being disabled but tdesktop Qt patchset has patches adding the support and thus the official binaries have sharp rendering.
