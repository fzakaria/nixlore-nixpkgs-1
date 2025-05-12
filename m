From: "thtrf" <thtrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: orbiter
Date: Mon, 12 May 2025 18:08:13 +0000
Message-ID: <388861.c2873508826@nixpkgs.nixlore.dev>
In-Reply-To: <388861@nixpkgs.nixlore.dev>
References: <388861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388861#issuecomment-2873508826
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't orbiter only be compiled on windows? d3d9 needs the DirectX SDK. 
We could try to compile without d3d9, but that would make the package incomplete.
