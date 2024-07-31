From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos - ollama - NVIDIA GeForce RTX 3060 Cuda not working
Date: Wed, 31 Jul 2024 13:10:52 +0000
Message-ID: <326913.c2260491403@nixpkgs.nixlore.dev>
In-Reply-To: <326913@nixpkgs.nixlore.dev>
References: <326913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326913#issuecomment-2260491403
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @asosnovsky 
> 
> I'll give that docker container setup a try!
> 
> Edit:
> 
> Works perfectly thank you, I just had to reinstall my models with `docker exec ollama ollama pull my-model`

You can install the ollama cli via pkgs.ollama and set the OLLAMA_HOST env to point at the container. That way you can manage it with the standard cli tool (or any gui)
