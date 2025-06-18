From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: 24.11.0.85 -> 25.03.0.66
Date: Wed, 18 Jun 2025 03:47:08 +0000
Message-ID: <406193.c2982569835@nixpkgs.nixlore.dev>
In-Reply-To: <406193@nixpkgs.nixlore.dev>
References: <406193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406193#issuecomment-2982569835
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @pbsds!

- It worked fine for me since day 1, no issues at all.
- @flacks had some issues, not sure if that was due to something on their end or an issue with this particular update.
- Not sure if @yechielw was using this with some frequency since they made the PR. 
- The other PR https://github.com/NixOS/nixpkgs/pull/398631 by @jstncnnr is similar, so not sure if they can chime in as well if they used this regularly since.

I feel at this point we should merge this (or the other PR - though I used this one, they are the same release from what I see), since worst case users can pick the previous version rather easily by picking one of the previous releases, e.g. https://github.com/NixOS/nixpkgs/pull/406193/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R2571.
