From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: pin to python311
Date: Thu, 11 Jul 2024 04:50:15 +0000
Message-ID: <325773.c2222024678@nixpkgs.nixlore.dev>
In-Reply-To: <325773@nixpkgs.nixlore.dev>
References: <325773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325773#issuecomment-2222024678
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this PR!

I always wonder with changes like this one (fix a dependency, or add a patch): How can we ensure to revert the change when it is not required anymore? Is there a good way to do so? Can we let this build fail when the distutils package is again available for Python3.12? Can we let a build fail when a patch becomes obsolete (but still applies perfectly fine)?
