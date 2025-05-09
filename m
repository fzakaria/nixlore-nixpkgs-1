From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-api-proxy: 1.0.16 -> 1.0.20
Date: Fri, 09 May 2025 14:25:32 +0000
Message-ID: <405166.c2866759484@nixpkgs.nixlore.dev>
In-Reply-To: <405166@nixpkgs.nixlore.dev>
References: <405166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405166#issuecomment-2866759484
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"/usr/lib/dde-api-proxy/dbus-proxy/dde-api-dbus-proxy-v1" in `misc/systemd/system/dde-api-dbus-proxy-v1.service` and `misc/systemd/user/dde-api-dbus-proxy-v1.service`, should replace to "$out/lib/dde-api-proxy/dbus-proxy/dde-api-dbus-proxy-v1"
