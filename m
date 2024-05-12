From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: 1.5.06 -> 1.6.00
Date: Sun, 12 May 2024 14:55:56 +0000
Message-ID: <308442.c2106273587@nixpkgs.nixlore.dev>
In-Reply-To: <308442@nixpkgs.nixlore.dev>
References: <308442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308442#issuecomment-2106273587
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, I can _only_ get it to run when unsetting the `QT_PLUGIN_PATH` environment variable.

Previously I described it here:
https://github.com/NixOS/nixpkgs/pull/301570#issuecomment-2094865591

`QT_PLUGIN_PATH= LightBurn`

My desktop is the KDE environment, maybe there are already qt plugins set at that point, and they clash with the vendored plugins of LightBurn ? I am wondering why it worked for @mibmo , but maybe you're not using KDE by default ?

Anyway, I think maybe some sort of wrapper is needed to make sure it runs on all systems.
