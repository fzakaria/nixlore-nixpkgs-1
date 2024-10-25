From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotatogram-desktop: switch to qt5 build
Date: Fri, 25 Oct 2024 15:06:12 +0000
Message-ID: <350831.c2438072940@nixpkgs.nixlore.dev>
In-Reply-To: <350831@nixpkgs.nixlore.dev>
References: <350831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350831#issuecomment-2438072940
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't be enough... It also needs changes in cmake_helpers, lib_base, lib_ui and kotatogram-desktop itself. I was able to apply the relevant commits of upstream's (tdesktop's) cmake_helpers, codegen, lib_base and tdesktop itself but the commit from lib_ui conflicts due to a rewrite in the relevant code.
