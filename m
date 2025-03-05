From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages should be more easily overridable
Date: Wed, 05 Mar 2025 05:10:20 +0000
Message-ID: <375431.c2699857391@nixpkgs.nixlore.dev>
In-Reply-To: <375431@nixpkgs.nixlore.dev>
References: <375431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375431#issuecomment-2699857391
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started some of the work needed to make this possible. One of the things is cleaning up `common/default.nix` since it's kinda unwieldy due to its size. I'm moving all the patches from `common/default.nix` to the specific package's `default.nix` so this should become easier to manage.
