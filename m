From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel-undervolt
Date: Sun, 07 Apr 2024 13:15:58 +0000
Message-ID: <301938.c2041468412@nixpkgs.nixlore.dev>
In-Reply-To: <301938@nixpkgs.nixlore.dev>
References: <301938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301938#issuecomment-2041468412
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The configuration file is meant to be modified. If you're including an example source file, sure, patch the installation to put it in $out/share. But DO NOT modify the source files to point to $out/, otherwise it will be trying to read from the read-only Nix store.

Sorry I am new to this but then I should modify the source to point to something like /home/{whoami}/.config/intel-undergolt?
