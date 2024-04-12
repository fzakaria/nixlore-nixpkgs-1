From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_{5,6}.miopen: fix test builds by linking gtest
Date: Fri, 12 Apr 2024 18:07:45 +0000
Message-ID: <300079.c2052234510@nixpkgs.nixlore.dev>
In-Reply-To: <300079@nixpkgs.nixlore.dev>
References: <300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300079#issuecomment-2052234510
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > From what I can tell these changes looks good. I'm currently running `nixpkgs-review` and it failed building `libjpeg-turbo` because some patch doesn't apply, but I don't see how that is related to this change.
> 
> It is not. This if fixed here: https://github.com/NixOS/nixpkgs/pull/300257

If the mivision failures are not related I would be willing to merge this
