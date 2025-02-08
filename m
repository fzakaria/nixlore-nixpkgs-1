From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nocodb: init
Date: Sat, 08 Feb 2025 02:27:48 +0000
Message-ID: <378544.c2644438963@nixpkgs.nixlore.dev>
In-Reply-To: <378544@nixpkgs.nixlore.dev>
References: <378544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378544#issuecomment-2644438963
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested it by just running the binary, it created a noco.db file and worked right out of the box.
> 
> I can't say for sure about if the module works because I didn't test but diff looks good to me.
> 
> This thing is 🔥. Only lacks vector database fields for embeddings IMO.

thanks luca, you can try out the module using the [upstream flake](https://github.com/nocodb/nocodb/?tab=readme-ov-file#nixos)
