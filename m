From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Thu, 19 May 2016 13:19:10 +0000
Message-ID: <327854.c2232712783@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712783
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm perfectly happy if the manual is just updated to say loudly and clearly "unset LD_LIBRARY_PATH before calling any Nix-built binary".
