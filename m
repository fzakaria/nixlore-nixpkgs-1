From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Kanata (Debugging broken darwin build)
Date: Wed, 26 Feb 2025 16:53:53 +0000
Message-ID: <366356.c2685640866@nixpkgs.nixlore.dev>
In-Reply-To: <366356@nixpkgs.nixlore.dev>
References: <366356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366356#issuecomment-2685640866
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to note, I did manage to get kanata running with the changes, but it still requires the karabiner driver to be installed and it is not compatible with the version that is currently bundled with karabiner elements. I need to look into whether there has been any discussion on packaging the driver independently as well so that the most recent version is also available.
