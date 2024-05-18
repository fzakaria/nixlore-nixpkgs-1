From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Gnome Commander File Manager
Date: Sat, 18 May 2024 15:41:57 +0000
Message-ID: <312657.c2118861620@nixpkgs.nixlore.dev>
In-Reply-To: <312657@nixpkgs.nixlore.dev>
References: <312657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312657#issuecomment-2118861620
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a PR https://github.com/NixOS/nixpkgs/pull/183362 but is way too old, and the latest version of gnome-commander still uses gtk2. A gtk3 port has been merged into master, but when I built it, it succeeded but segfaults. Will revisit later.
