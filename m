From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 17:27:02 +0000
Message-ID: <387750.c2745377122@nixpkgs.nixlore.dev>
In-Reply-To: <387750@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#issuecomment-2745377122
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think, @badabing2005? Would patching the config defaults in NixOS to point to the latest version of android-tools (`platform_tools_path`) go against your intentions? Note that this would _not_ inhibit a user from selecting a different version, nor would it override their existing configurations.
