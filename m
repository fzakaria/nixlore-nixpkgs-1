From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.2.1 -> 1.3.1
Date: Fri, 23 May 2025 22:27:31 +0000
Message-ID: <410196.c2905940417@nixpkgs.nixlore.dev>
In-Reply-To: <410196@nixpkgs.nixlore.dev>
References: <410196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410196#issuecomment-2905940417
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> oh wow:
> 
> ```
> link: duplicated definition of symbol dlopen,
> from github.com/ebitengine/purego and github.com/ebitengine/purego
> ```

Yes, this is the go issue mentioned above (golang/go#73617). It looks like upstream has an open PR that would work around it (yorukot/superfile#837).
