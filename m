From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: 2.20.0 -> 2.21.0
Date: Mon, 05 Aug 2024 13:39:50 +0000
Message-ID: <332464.c2269106800@nixpkgs.nixlore.dev>
In-Reply-To: <332464@nixpkgs.nixlore.dev>
References: <332464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332464#issuecomment-2269106800
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see in the release notes mention about libnm -> libdbus. Does anyone use the wifi module to validate? Seems like we should be adding libdbus as a linux dependency and removing networkmanager. 

EDIT: looks like we're already including dbus as a dependency. Might just need to remove  networkmanager.
