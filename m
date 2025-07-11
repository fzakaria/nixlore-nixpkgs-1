From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-25.05] opencode: 0.0.46 -> 0.2.33
Date: Fri, 11 Jul 2025 09:56:38 +0000
Message-ID: <424150.c3061593583@nixpkgs.nixlore.dev>
In-Reply-To: <424150@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150#issuecomment-3061593583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hello, I made a few comments, let me know if you need some clarifications.
> 
> I don't have experience with backports, but I believe it might be better to incorporate these changes into #423443 first and then backport them, rather than applying them directly here. What do you think?

Yes, good idea. Usually a backport is made after the branch has been merged to `master`.
