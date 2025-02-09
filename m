From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 21:04:08 +0000
Message-ID: <379881.c2646600260@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646600260
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `boring-ssl` fails with:
> 
> ```
> mkdir: cannot create directory 'build': File exists
> ```

I'm not calling `mkdir` on `build`. I would need to get on a Darwin to fix this.

Maybe @NixOS/darwin-core can help here?
