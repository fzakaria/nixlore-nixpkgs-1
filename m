From: "mmalter" <mmalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea service would not boot because of a missing certificate.
Date: Thu, 09 May 2024 01:23:16 +0000
Message-ID: <309461.c2101756991@nixpkgs.nixlore.dev>
In-Reply-To: <309461@nixpkgs.nixlore.dev>
References: <309461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309461#issuecomment-2101756991
X-GitHub-Login: mmalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it looks like my testing routine was flawed. I was actually never removing the generated qcow image… At this point I can't reproduce the bug and I don't know at which point I messed up. So I cannot provide you with a minimal configuration.nix.

I guess it is better to close this issue.
