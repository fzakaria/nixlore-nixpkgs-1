From: "adamoudad" <adamoudad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add hmac-sha2-512 to default Macs for OpenSSH
Date: Tue, 06 Aug 2024 17:31:50 +0000
Message-ID: <330874.c2271796977@nixpkgs.nixlore.dev>
In-Reply-To: <330874@nixpkgs.nixlore.dev>
References: <330874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330874#issuecomment-2271796977
X-GitHub-Login: adamoudad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was removed in #231165 because they are MAC-then-Encrypt algorithms.
> 
> Workaround appeared in the NixOS 23.05 release notes: [#231165 (comment)](https://github.com/NixOS/nixpkgs/pull/231165#issuecomment-1567409129)
> 
> The mozilla team that did the public security work was layed off back in 2020, so that documentation is sadly outdated.

I see, my bad.
Then, I will close the PR if no more comments on this.
