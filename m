From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Tue, 06 Feb 2024 16:17:19 +0000
Message-ID: <284056.c1930205553@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1930205553
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a better workaround to this but I'm also not sure we should include such a workaround since Hydra appears to be unaffected?

Are there any common quirks to your respective setups, like mounting /tmp noatime or the file system?
