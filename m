From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq: 8.20+rc1 -> 8.20.0
Date: Wed, 04 Sep 2024 14:19:04 +0000
Message-ID: <339547.c2329199229@nixpkgs.nixlore.dev>
In-Reply-To: <339547@nixpkgs.nixlore.dev>
References: <339547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339547#issuecomment-2329199229
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native-compute has been disabled for a while. Currently, running `coqtop -native-compiler yes` yields:

> Warning: Native compiler is disabled, -native-compiler yes option ignored.
