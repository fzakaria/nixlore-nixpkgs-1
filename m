From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages, R: R 4.3.3 -> 4.4.1 and bump rPackages
Date: Tue, 11 Jun 2024 11:24:18 +0000
Message-ID: <315015.c2160500408@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015#issuecomment-2160500408
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't yet see how `openrlib` can be a set at [_rinterface_capi:690](https://github.com/rpy2/rpy2/blob/RELEASE_3_5_16/rpy2/rinterface_lib/_rinterface_capi.py#L690), but I will keep thinking.

That doesn't seem possible, perhaps the migration to sage 10.4beta9 you suggested is the way to go. If the RC is due soon we probably don't want to spend too much effort on figuring out this python 3.11 bug.
