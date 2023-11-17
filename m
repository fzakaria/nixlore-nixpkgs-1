From: "6t8k" <6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] audacity: 3.4.1 -> 3.4.2
Date: Fri, 17 Nov 2023 02:17:28 +0000
Message-ID: <267963.c1815644365@nixpkgs.nixlore.dev>
In-Reply-To: <267963@nixpkgs.nixlore.dev>
References: <267963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267963#issuecomment-1815644365
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, [fa90296](https://github.com/NixOS/nixpkgs/pull/267963/commits/fa902960470b40a5efb1862f8e5f0d39709cd863) broke it. Do not merge!

In the menu, File -> Open, then instead of the dialog showing up, the process crashes with:

`Trace/breakpoint trap (core dumped)`

On [bdbadef](https://github.com/NixOS/nixpkgs/pull/267963/commits/bdbadef293acf4889fc1f796f2d8e528dc2597a9), the crash does not occur.

But should double-wrapping be necessary? I guess at this point it may be better to just drop [fa90296](https://github.com/NixOS/nixpkgs/pull/267963/commits/fa902960470b40a5efb1862f8e5f0d39709cd863) and look into the wrapping issue separately?

(looks like you can't retract/dismiss your approval if you don't have a maintainer role)
