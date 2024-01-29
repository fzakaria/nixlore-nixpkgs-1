From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I generate iPXE files of a flake?
Date: Mon, 29 Jan 2024 14:34:59 +0000
Message-ID: <284715.c1914819700@nixpkgs.nixlore.dev>
In-Reply-To: <284715@nixpkgs.nixlore.dev>
References: <284715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284715#issuecomment-1914819700
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are looking for https://github.com/DeterminateSystems/nix-netboot-serve, which allows serving a NixOS system closure as an initrd over http/https.
