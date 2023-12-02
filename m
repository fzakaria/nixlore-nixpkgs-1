From: "orhnk" <orhnk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching RustRover JetBrains IDE
Date: Sat, 02 Dec 2023 20:20:20 +0000
Message-ID: <271612.c1837244838@nixpkgs.nixlore.dev>
In-Reply-To: <271612@nixpkgs.nixlore.dev>
References: <271612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271612#issuecomment-1837244838
X-GitHub-Login: orhnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem initiated because I have installed the bare product at first. (Then changed it to get patched)
Before switching to the patched config format. I did install some plugins (e.g ideavim) which was then listed in the patchlist.
The ideavim I'd installed before patching conflicted with the patched version so nothing did actually get patched (because the file-tree was there) so I saw some errors related to plugins I have already patched.

So deleting the plug-ins and restrating the IDE will fix your issue.

(Because the plugins I've installed before patching will get replaced by the patched versions)
