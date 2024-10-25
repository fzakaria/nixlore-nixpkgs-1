From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rqbit: 6.0.0 -> 7.0.1
Date: Fri, 25 Oct 2024 16:30:27 +0000
Message-ID: <350989.c2438271158@nixpkgs.nixlore.dev>
In-Reply-To: <350989@nixpkgs.nixlore.dev>
References: <350989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350989#issuecomment-2438271158
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to modify and patch the build command of the dependency for a while now. Sadly I have had no luck in that since the file needs to be changed within the entire source and cannot be overridden before building the tauri front-end. 
So I would assume that there is another way to do this. I just have no idea how as of yet. Still working on it.
