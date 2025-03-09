From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.luna-usb: 0.1.3 -> 0.2.0
Date: Sun, 09 Mar 2025 12:33:00 +0000
Message-ID: <388373.c2708834292@nixpkgs.nixlore.dev>
In-Reply-To: <388373@nixpkgs.nixlore.dev>
References: <388373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388373#issuecomment-2708834292
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release of `cynthion` still has a dependency on `luna-usb~=0.1`. As long as nothing else depends on `luna-usb` in nixpkgs, think we should wait until `cynthion` updates to `amaranth=0.5` and then update this whole set of packages all in one go.
