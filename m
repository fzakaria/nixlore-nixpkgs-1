From: "MrHamel" <MrHamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How do I generate iPXE files of a flake?
Date: Mon, 29 Jan 2024 08:50:23 +0000
Message-ID: <284715.c1914227778@nixpkgs.nixlore.dev>
In-Reply-To: <284715@nixpkgs.nixlore.dev>
References: <284715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284715#issuecomment-1914227778
X-GitHub-Login: MrHamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticing as I go further into this adventure, the initrd file is zstd compressed. I don't know if that impacts anything, but I still run into that kernel panic, whether it's the compressed or uncompressed version.
