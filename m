From: "9glenda" <9glenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lc0: init at 0.30.0
Date: Thu, 02 May 2024 15:26:45 +0000
Message-ID: <305525.c2090806880@nixpkgs.nixlore.dev>
In-Reply-To: <305525@nixpkgs.nixlore.dev>
References: <305525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305525#issuecomment-2090806880
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case the `meta.platforms` should be left as is, and we'd set `meta.broken = stdenv.hostPlatform.isDarwin;`
> 
> Also why was the `pname` moved up a line?

I fixed the messed up formatting and marked darwin as broken
