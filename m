From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace `stdenv.is` with `stdenv.hostPlatform.is`
Date: Thu, 12 Sep 2024 19:53:31 +0000
Message-ID: <341407.c2347119991@nixpkgs.nixlore.dev>
In-Reply-To: <341407@nixpkgs.nixlore.dev>
References: <341407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341407#issuecomment-2347119991
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I confirmed the first commit matches the command mentioned.
> 
> There are two more patterns maybe worth replacing:
> 
>     * `stdenv'.is`
> 
>     * `stdenvNoCC.is`

Done and commands added to commit msg
