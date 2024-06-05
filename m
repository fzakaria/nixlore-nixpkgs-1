From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeduvpn-common: 1.2.1 -> 2.0.0
Date: Wed, 05 Jun 2024 07:29:05 +0000
Message-ID: <317353.c2149077775@nixpkgs.nixlore.dev>
In-Reply-To: <317353@nixpkgs.nixlore.dev>
References: <317353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317353#issuecomment-2149077775
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this PR breaks `pythonPackages.eduvpn-common` which needs to adapt the patch file.

The patch for setup.py is no longer needed so we can remove that one
