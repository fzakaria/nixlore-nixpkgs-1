From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Tue, 09 Jul 2024 19:01:02 +0000
Message-ID: <325909.c2218435416@nixpkgs.nixlore.dev>
In-Reply-To: <325909@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#issuecomment-2218435416
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #324235

Ah alright, didn't notice that PR when I was searching for this failure for some reason... I was gonna try pinning to 311 but saw the first module error was able to be worked around with setuptools (according to docs). Looks like doronbehar ran into the same thing in that PR...
