From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql-workbench: 8.0.38 -> 8.0.40
Date: Tue, 31 Dec 2024 02:38:52 +0000
Message-ID: <369504.c2566084588@nixpkgs.nixlore.dev>
In-Reply-To: <369504@nixpkgs.nixlore.dev>
References: <369504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369504#issuecomment-2566084588
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you do the patches using substituteInPlace?
> 
> That way you can generalize the patching procedure and do not need to update patches on bumps and let the machine do the work for you.

Might be a good idea.
Though it's not consistent when it's using `/usr/bin` vs `/bin`
I'll try to come up with something tomorrow.
