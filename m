From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harlequin: 2.0.0 -> 2.1.2
Date: Sun, 08 Jun 2025 18:57:48 +0000
Message-ID: <409007.c2954226260@nixpkgs.nixlore.dev>
In-Reply-To: <409007@nixpkgs.nixlore.dev>
References: <409007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2954226260
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's interesting, I don't encounter this issue 🤔
> > How did you run it? And what is your platform?
> 
> Ran it in a nixpkgs-review shell, on x86_64-linux.

I just did with no issues on x86_64-linux. Using `nixpkgs-review pr 409007` and then just running `harlequin`.  
Note that the package also has tests and also tries to run harlequin, and does successfully looking at the [nixpkgs-review](https://github.com/NixOS/nixpkgs/pull/409007#issuecomment-2953914113) output. :thinking: 

> I was also thinking. If harlequin 2.0.0 also has this tree-sitter-sql dependency. Ideally it should appear in a separate commit - is it is not a change related to the update.

Can do, originally harlequin 2.0.0 was working fine though, it's likely that tree-sitter changed on master. Will try to separate in two commits.
