From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name: remove concurrency group
Date: Wed, 22 May 2024 03:26:14 +0000
Message-ID: <313345.rc1609206709@nixpkgs.nixlore.dev>
In-Reply-To: <313345.patch.d87803b7428d@nixpkgs.nixlore.dev>
References: <313345@nixpkgs.nixlore.dev> <313345.patch.d87803b7428d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313345#discussion_r1609206709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -18,13 +18,6 @@ on:
>  
>  permissions: {}
>  
> -# Create a check-by-name concurrency group based on the pull request number. if
> -# an event triggers a run on the same PR while a previous run is still in
> -# progress, the previous run will be canceled and the new one will start.

Can you replace this with a comment saying why we don't want a concurrency group? Otherwise somebody might just want to add this again in the future :)

Ideally also link to the github feature requests
