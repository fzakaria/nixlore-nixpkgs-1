From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rstudio: build as electron app, add darwin support
Date: Fri, 21 Feb 2025 23:51:39 +0000
Message-ID: <362637.c2675837642@nixpkgs.nixlore.dev>
In-Reply-To: <362637@nixpkgs.nixlore.dev>
References: <362637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362637#issuecomment-2675837642
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't think I want to track the BLAS thing down in this PR. I think I also have the solution to the visual mode issue now. I'll re-check x86_64-linux first, since it was a bigger change and if it works I'll check x86_64-darwin.
> 
> Okay, x86_64-linux still works, would appreciate if you tried if aarch64-darwin works now

visual mode works now :)

I guess we can live with the system BLAS being used on Darwin, it’s not the 100%, but I doubt it’ll have much impact in practice.
