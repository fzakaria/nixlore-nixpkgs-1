From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: system.fsPackages
Date: Thu, 07 Dec 2023 20:27:53 +0000
Message-ID: <272619.c1846061716@nixpkgs.nixlore.dev>
In-Reply-To: <272619@nixpkgs.nixlore.dev>
References: <272619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272619#issuecomment-1846061716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you recommend just using systemPackages instead?

No, as said earlier, fsPackages is used by other modules.

Though IMO we should just have an sshfs module if the option's meant to be internal...
