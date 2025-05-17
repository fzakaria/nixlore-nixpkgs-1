From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: qt6.qtdeclarative
Date: Sat, 17 May 2025 13:20:34 +0000
Message-ID: <384761.c2888389696@nixpkgs.nixlore.dev>
In-Reply-To: <384761@nixpkgs.nixlore.dev>
References: <384761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384761#issuecomment-2888389696
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hrm in this more recent diff it seems to be different differences: https://reproducible.nixos.org/diffoscope/qtdeclarative-adaa24fbf467/ce4c32b5fadfc2aecd57cac7cac737d95c59c1f9faf52af4ebc95ebda419fdab.html

For example symbols starting with `_ZZZNK21QmlCacheGeneratedCode68_qt_0x2d_project_0x2e_org_imports_QtQuick_Controls_Fusion_Dialog` are different between these builds
