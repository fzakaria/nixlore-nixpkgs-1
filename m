From: "AdoPi" <AdoPi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sat, 24 Feb 2024 17:27:43 +0000
Message-ID: <291017.c1962429519@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#issuecomment-1962429519
X-GitHub-Login: AdoPi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I wanted to explicit the option as I've found a bug when it is not set by default event if mailutils is installed on the system, see here: https://lists.gnu.org/archive/html/bug-gnu-emacs/2023-08/msg00645.html. 

I will try to work on 

```
    Reword the commit message according to the contributing guidelines.
    Rebase the PR over staging (convert to draft before).
```
as @AndersonTorres said. 

Sorry this is my first PR on nix.
