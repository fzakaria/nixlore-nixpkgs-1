From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.ray-cpp: init at 2.44.0
Date: Mon, 31 Mar 2025 22:02:40 +0000
Message-ID: <394916.c2767515860@nixpkgs.nixlore.dev>
In-Reply-To: <394916@nixpkgs.nixlore.dev>
References: <394916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394916#issuecomment-2767515860
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe ray-cpp shouldn't be under pythonPackages? The entire wheel is just a cpp library.
> 
> Idk, it is still a proper `import`able python library, isn't it?

Nope, it's really just a cpp library.
