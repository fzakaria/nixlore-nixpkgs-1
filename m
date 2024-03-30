From: "Talleyrand-34" <Talleyrand-34@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild error when using Fish due to env variables
Date: Sat, 30 Mar 2024 19:20:49 +0000
Message-ID: <297651.c2028447831@nixpkgs.nixlore.dev>
In-Reply-To: <297651@nixpkgs.nixlore.dev>
References: <297651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297651#issuecomment-2028447831
X-GitHub-Login: Talleyrand-34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I tested again and it works.

For the record the error was "error: file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I)"
