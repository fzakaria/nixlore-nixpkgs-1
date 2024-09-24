From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qemu
Date: Tue, 24 Sep 2024 13:39:53 +0000
Message-ID: <344013.c2371308438@nixpkgs.nixlore.dev>
In-Reply-To: <344013@nixpkgs.nixlore.dev>
References: <344013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344013#issuecomment-2371308438
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I misread [this line](https://github.com/cmacrae/flakelight-darwin/blob/3e211e1cf6e4b08e1669dd96db911809c027f273/flake.nix#L12); I assumed this meant it was using whatever `flakelight` was following. I'll dig around to see how to specify its `nixpkgs` dependency. Sorry for the noise.
