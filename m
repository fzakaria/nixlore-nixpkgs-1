From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: add dev and lib outputs to prevent cross comp issues
Date: Mon, 05 Aug 2024 20:14:30 +0000
Message-ID: <330065.c2269838255@nixpkgs.nixlore.dev>
In-Reply-To: <330065@nixpkgs.nixlore.dev>
References: <330065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330065#issuecomment-2269838255
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsLLVM.glslang`, idk how it even built locally looking at the symlink creation. It's using dev instead of bin. Should be able to fix it tonight after work.
