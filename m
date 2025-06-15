From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards better maintainer pings: Split up package sets into separate files
Date: Sun, 15 Jun 2025 19:54:35 +0000
Message-ID: <417010.c2974664246@nixpkgs.nixlore.dev>
In-Reply-To: <417010@nixpkgs.nixlore.dev>
References: <417010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417010#issuecomment-2974664246
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For jetbrains, we could to this, even though most often all packages are updates at once.
I have a note in the back of my head that splitting up into more files can lead to longer eval times (when eval-ing full nixpkgs at least). I don't really remember if this is outdated information tho. For jetbrians this is not important, but for others sets it might
