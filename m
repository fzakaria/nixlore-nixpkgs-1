From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib: support alternative type names
Date: Tue, 09 Apr 2024 17:59:45 +0000
Message-ID: <300664.c2045795893@nixpkgs.nixlore.dev>
In-Reply-To: <300664@nixpkgs.nixlore.dev>
References: <300664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300664#issuecomment-2045795893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would `class` be a suitable name to use in the type description?
We'd automatically have descriptions like:
- `nixos module`
- `nixosTest module`
- `nixpkgsConfig module`

and whichever classes may exist in the wild.
