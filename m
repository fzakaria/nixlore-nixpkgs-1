From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dtk6: init
Date: Fri, 17 May 2024 17:54:04 +0000
Message-ID: <310305.c2118121930@nixpkgs.nixlore.dev>
In-Reply-To: <310305@nixpkgs.nixlore.dev>
References: <310305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310305#issuecomment-2118121930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> only on NixOS `CMAKE_INSTALL_LIBDIR` is an absolute path, these patches will cause the prefix (generally `/usr`) to be missing on other distribution.

NixOS often exposes errors in cmake usages where the variables are used incorrectly because we rely on install dir and install prefix.

> I used '-DCMAKE_INSTALL_LIBDIR=lib' before, but it doesn't work for multiple-outputs，this makes CMAKE_INSTALL_PREFIX no longer reliable, includedir and libdir have different PREFIX

Then there is likely another issue somewhere else because that is a fix we usually use.
