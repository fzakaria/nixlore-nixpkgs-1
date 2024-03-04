From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: install xsettingsd
Date: Mon, 04 Mar 2024 13:53:06 +0000
Message-ID: <293253.c1976630301@nixpkgs.nixlore.dev>
In-Reply-To: <293253@nixpkgs.nixlore.dev>
References: <293253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293253#issuecomment-1976630301
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might want to patch kde-gtk-config to use the discovered path instead. There's also this abomination: https://invent.kde.org/plasma/kde-gtk-config/-/blob/master/kded/config_editor/xsettings.cpp#L49
