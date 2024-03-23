From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't patch hidden files
Date: Sat, 23 Mar 2024 11:17:36 +0000
Message-ID: <297044.c2016457004@nixpkgs.nixlore.dev>
In-Reply-To: <297044@nixpkgs.nixlore.dev>
References: <297044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297044#issuecomment-2016457004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this myself and the problem is that lua is not in buildInputs, nothing related to patchShebangs.
