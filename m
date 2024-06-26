From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebeat: Improve options
Date: Wed, 26 Jun 2024 16:11:20 +0000
Message-ID: <322425.c2192087052@nixpkgs.nixlore.dev>
In-Reply-To: <322425@nixpkgs.nixlore.dev>
References: <322425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322425#issuecomment-2192087052
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Is it possible to set default values for `attrOf submodule`, which can be set like `outputs.<name>.enable` ?
I tried setting the default value [(see code)](https://github.com/NixOS/nixpkgs/pull/322425/files#diff-73d78e5309cf1e59e89c5b4a2495f15e8de4164eea0d6ebc140cfcce7f16500fR134-R154), but I don't think this is going to work.

Do you see any other way to accomplish this without removing the default option (which again is a breaking change)?

Is there also a simpler solution to filter the outputs attrs to only get the enabled [(see code)](https://github.com/NixOS/nixpkgs/pull/322425/commits/fd2bd02e53954d6f161d3dd13dca26663cfbc9a6#diff-73d78e5309cf1e59e89c5b4a2495f15e8de4164eea0d6ebc140cfcce7f16500fR245-R246)?
