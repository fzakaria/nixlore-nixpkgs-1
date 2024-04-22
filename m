From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a Nixpkgs system for non-NixOS Linux and NetBSD
Date: Mon, 22 Apr 2024 20:26:02 +0000
Message-ID: <306038.c2070892339@nixpkgs.nixlore.dev>
In-Reply-To: <306038@nixpkgs.nixlore.dev>
References: <306038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306038#issuecomment-2070892339
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For one off things, you can just copy the resultant binary from the nix store -- just copy whatever is in the `~/result` folder. https://stackoverflow.com/questions/68684970/how-to-build-and-distribute-binary-packages-with-nix
