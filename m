From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Sat, 04 May 2024 07:30:26 +0000
Message-ID: <307731.c2094063589@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2094063589
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that's bad. I'm happy we caught it now though? I'd be pretty miffed if rolling back from 24.05 to 23.11 would break rebooting without any mention of that in the release notes. 

Do we have a good understanding of why switching from dbus to dbus-broker doesn't cause issues but the other way around does? Did we skip restarting dbus in the one direction?
