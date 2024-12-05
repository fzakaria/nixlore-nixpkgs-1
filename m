From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nct6687d: 0-unstable-2024-09-02 -> 0-unstable-2024-11-05
Date: Thu, 05 Dec 2024 03:26:49 +0000
Message-ID: <361739.c2519008603@nixpkgs.nixlore.dev>
In-Reply-To: <361739@nixpkgs.nixlore.dev>
References: <361739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361739#issuecomment-2519008603
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather you didn't merge PRs for kernel modules that you cannot even verify basic functionality of. If nobody is around to do such basic QA on a kernel module (or any other package for that matter), that package should either be removed or at the very least not be changed as to not break it.

I'd also rather you didn't signal approval on PRs when you have done no QA whatsoever. (There is no diff worth approving of in @r-ryantm PRs; they're trivial and almost guaranteed to be correct code-wise.)

I'm going to merge this when I get around to testing it on my machine. There is no urgency in updating this package.
