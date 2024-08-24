From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Sat, 24 Aug 2024 03:07:21 +0000
Message-ID: <335550.c2308013133@nixpkgs.nixlore.dev>
In-Reply-To: <335550@nixpkgs.nixlore.dev>
References: <335550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335550#issuecomment-2308013133
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the override from `gdbm` and I can build and run vmware just fine. Could you just update the dependency version to 1.24 and remove the install override?
