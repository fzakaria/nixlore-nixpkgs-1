From: "NTBBloodbath" <NTBBloodbath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] penpot-desktop: 0.13.1 -> 0.18.1
Date: Wed, 28 May 2025 04:30:31 +0000
Message-ID: <407337.c2914875527@nixpkgs.nixlore.dev>
In-Reply-To: <407337@nixpkgs.nixlore.dev>
References: <407337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407337#issuecomment-2914875527
X-GitHub-Login: NTBBloodbath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is the self-hosting optional? if so i think it is better to not wrap the entrypoint with docker, since some may prefer to use podman or not include docker in their system closure at all

Yes, it is optional. I'm not sure anyone can use podman unless heavily patching the source code, although it would be good to be able to remove the dependency on docker if the end user so desires. Do you have any idea what I could do in that case to avoid wrapping? Feel free to point out some docs if required, I would like to learn a little more about Nix :)
