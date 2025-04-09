From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 03:08:57 +0000
Message-ID: <397240.c2788169481@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2788169481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Downstream, this will cause tiny breakages of basic functionality (eps/pdf, GUI)

Not true. The gs executable already isn't available cause ghostscript isn't propagated. The tk stuff only relies on tkinter and not on native libraries.
