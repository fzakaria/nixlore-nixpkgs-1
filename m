From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Thu, 08 May 2025 14:01:33 +0000
Message-ID: <405256.c2863185468@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Considering this we maybe should make this part of an nspawn NixOS profile?
Moving this to nixpkgs unless there is something we can do in nix to make it work under these conditions.
