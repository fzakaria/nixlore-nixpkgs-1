From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: split dbus into dbus-utils and dbus-daemon for dbus-broker
Date: Tue, 02 Apr 2024 23:23:08 +0000
Message-ID: <300458.c2033273513@nixpkgs.nixlore.dev>
In-Reply-To: <300458@nixpkgs.nixlore.dev>
References: <300458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300458#issuecomment-2033273513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just checked the package and the default plus the lib output is barely 1 MB big and the dbus-daemon executable alone is just 283KB. That really neglible size difference does not justify the added complexity of splitting the package into even more outputs.
