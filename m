From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.nvidia_x11
Date: Wed, 03 Apr 2024 15:25:01 +0000
Message-ID: <301221.c2034919499@nixpkgs.nixlore.dev>
In-Reply-To: <301221@nixpkgs.nixlore.dev>
References: <301221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301221#issuecomment-2034919499
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be a bug in NixGL.

In the following line it overrides using the wrong original parameter: https://github.com/nix-community/nixGL/blob/d709a8abcde5b01db76ca794280745a43c8662be/nixGL.nix#L84
