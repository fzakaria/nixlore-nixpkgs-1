From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename confusable license attributes (`apsl20`, `lgpl2Only`, `lgpl2Plus`)
Date: Fri, 05 Apr 2024 19:30:57 +0000
Message-ID: <301908.c2040505305@nixpkgs.nixlore.dev>
In-Reply-To: <301908@nixpkgs.nixlore.dev>
References: <301908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301908#issuecomment-2040505305
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we just rename all the licenses to their SPDX identifiers?  It would be a bigger change, but would probably make things quite a lot easier.

If we don't want to do that, I like the changes you've suggested here.  I'd probably go "apple-psl", which is easier to read than the variant without the dash, without being redundant.
