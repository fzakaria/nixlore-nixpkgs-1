From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos - ollama - NVIDIA GeForce RTX 3060 Cuda not working
Date: Wed, 31 Jul 2024 03:10:44 +0000
Message-ID: <326913.c2259554105@nixpkgs.nixlore.dev>
In-Reply-To: <326913@nixpkgs.nixlore.dev>
References: <326913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326913#issuecomment-2259554105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @asosnovsky 
I'll give that docker container setup a try!
Edit:
Works perfectly thank you, I just had to reinstall my models with `docker exec ollama ollama pull my-model`
