From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: system.fsPackages
Date: Thu, 07 Dec 2023 14:35:10 +0000
Message-ID: <272619.c1845452813@nixpkgs.nixlore.dev>
In-Reply-To: <272619@nixpkgs.nixlore.dev>
References: <272619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272619#issuecomment-1845452813
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's marked with `internal = true;` implying it's not intended for end-user use. How did you encounter this option?

BTW it's also used in the systemd-boot and systemd-homed modules.
