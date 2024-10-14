From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam(?)
Date: Mon, 14 Oct 2024 21:00:37 +0000
Message-ID: <348369.c2412336930@nixpkgs.nixlore.dev>
In-Reply-To: <348369@nixpkgs.nixlore.dev>
References: <348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348369#issuecomment-2412336930
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-hardware is a repo of set of modules designed for specific hardwares. The modules themselves may import `pixmap` in your `hardware.graphics`, even if you explicitly did not do so in your configuration. Either way, this should be fixed when the channels are updated.
