From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: add support for wrapping
Date: Thu, 29 Feb 2024 10:37:40 +0000
Message-ID: <291854.c1970855155@nixpkgs.nixlore.dev>
In-Reply-To: <291854@nixpkgs.nixlore.dev>
References: <291854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291854#issuecomment-1970855155
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now pushed an update that really adds the makeWrapperArgs capability to all writers in `pkgs/build-suppert/writers/script.nix`.
In order to achieve that, some function signatures had to be modified. This is done via overloading to break existing code.

See updated issue description for more info
