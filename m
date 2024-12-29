From: "curtbushko" <curtbushko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Sun, 29 Dec 2024 18:35:16 +0000
Message-ID: <342082.c2564808430@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2564808430
X-GitHub-Login: curtbushko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I caused this error for myself by having an incorrect hardware-configuration.nix file for a machine I was rebuilding. Putting the correct version in place and rebuilding fixed the problem.
