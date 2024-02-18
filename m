From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: k3s_1_27 -> k3s_1_28
Date: Sun, 18 Feb 2024 16:27:31 +0000
Message-ID: <287782.c1951377177@nixpkgs.nixlore.dev>
In-Reply-To: <287782@nixpkgs.nixlore.dev>
References: <287782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287782#issuecomment-1951377177
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that means that we want to land #287792 before we land this one so the default k3s attribute works.
> 
> We accidentally broke 1_28 when #286095 merged, so before swapping the default to 1_28 we should fix that.
> 
> Apart from waiting on your fix to 1_28 to merge, this looks good to me!

Yes, you are right.
