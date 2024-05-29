From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `gnomeExtensions.system-monitor`: patch to add `GTop` to the extension's path
Date: Wed, 29 May 2024 13:27:47 +0000
Message-ID: <310143.c2137416938@nixpkgs.nixlore.dev>
In-Reply-To: <310143@nixpkgs.nixlore.dev>
References: <310143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310143#issuecomment-2137416938
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `gnomeExtensions.system-monitor` to `environment.systemPackages`, this fix works in my test vm. It seems this pr only fixes the standalone version of this extension, but not the one shipped with `gnomeExtensions.gnome-shell-extensions`.
