From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/television: init module
Date: Fri, 11 Apr 2025 13:17:10 +0000
Message-ID: <397872.c2796894820@nixpkgs.nixlore.dev>
In-Reply-To: <397872@nixpkgs.nixlore.dev>
References: <397872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397872#issuecomment-2796894820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We usually do this:

https://github.com/NixOS/nixpkgs/blob/3654cda7fdba4ed3396f61aaf749893078175e66/pkgs/by-name/fh/fh/package.nix#L44-L49

Adding a module specifically for completion generation hasn't done anywhere before.
