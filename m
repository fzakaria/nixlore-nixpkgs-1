From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 19:34:21 +0000
Message-ID: <334340.c2286988250@nixpkgs.nixlore.dev>
In-Reply-To: <334340@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#issuecomment-2286988250
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the failing mknods with the closed driver too (including after I clean up by forcefully `rm -rf`ing them and `rmmod`ign everything nvidia-realted)
