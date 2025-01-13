From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arpack-mpi: workaround darwin link error / append '-mpi' to pname
Date: Mon, 13 Jan 2025 02:56:46 +0000
Message-ID: <371421.c2586086388@nixpkgs.nixlore.dev>
In-Reply-To: <371421@nixpkgs.nixlore.dev>
References: <371421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371421#issuecomment-2586086388
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > not sure what is going on with your darwin systems.
> 
> Me neither :D

maybe running outside of the sandbox? I've seen nixpkg-review results for darwin fail in various ways due to build impurities recently.
