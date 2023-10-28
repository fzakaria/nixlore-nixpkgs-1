From: "KueckiEben" <KueckiEben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Launcher gog's games won't install
Date: Sat, 28 Oct 2023 09:21:13 +0000
Message-ID: <262299.c1783757921@nixpkgs.nixlore.dev>
In-Reply-To: <262299@nixpkgs.nixlore.dev>
References: <262299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262299#issuecomment-1783757921
X-GitHub-Login: KueckiEben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that heroic needs unzip to be installed to extract the gog linux installers. When I have pkgs.unzip somewhere in my installed packages (home or system), it just works. Probably it will have to be added to the heroic wrapper.
