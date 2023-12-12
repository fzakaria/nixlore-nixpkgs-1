From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde Partition Manager has entire window disabled
Date: Tue, 12 Dec 2023 16:37:44 +0000
Message-ID: <273659.c1852402674@nixpkgs.nixlore.dev>
In-Reply-To: <273659@nixpkgs.nixlore.dev>
References: <273659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273659#issuecomment-1852402674
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kpmcore needs dbus access for the program to work, so you have to use `programs.partition-manager.enable` instead.
