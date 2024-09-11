From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Wed, 11 Sep 2024 15:33:36 +0000
Message-ID: <322400.c2344007715@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2344007715
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre yeah, sorry for belabouring. I used with the following snippet and docker daemon should start all containers according to the `restart` specification.

> To use cdi with docker-compose one is supposed to do:
> 
> ```yaml
>     deploy:
>       resources:
>         reservations:
>           devices:
>            - driver: cdi
>              device_ids:
>                 - nvidia.com/gpu=all
> ```
> 
> From what I found after bouncing around in github.
