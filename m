From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 14:17:02 +0000
Message-ID: <267247.c1825738119@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825738119
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, let's start with the separate hook, affecting only the runpaths

> I propose to proceed with the original impure patch

It wasn't impure though, you still record the absolute path to the concrete revision of cuda_compat, just that you don't enforce it to be immediately loaded. It's only the the libnvrm* that would be loaded impurely
