From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Sat, 10 Aug 2024 08:41:12 +0000
Message-ID: <293017.c2280363104@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2280363104
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the build currently fails for me due to `O=$$(buildRoot)` winding up in the make flags somehow. Can somebody else reproduce this?

edit: I am on nixos-unstable, 5e0ca22929f3342b19569b21b2f3462f053e497b for reference
