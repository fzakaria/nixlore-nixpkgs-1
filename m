From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.141.3 -> 0.144.4
Date: Mon, 22 Jul 2024 20:40:14 +0000
Message-ID: <324549.c2243776430@nixpkgs.nixlore.dev>
In-Reply-To: <324549@nixpkgs.nixlore.dev>
References: <324549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324549#issuecomment-2243776430
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can easily check by using `nix run github:nixos/nixpkgs/refs/pull/324549/merge#zed-editor`.

Sorry for asking in a closed pull request, but I am also eager to try it out, and I am getting the following error:
```sh
error:
       … while fetching the input 'github:nixos/nixpkgs/refs/pull/324549/merge'

       error: unable to download 'https://api.github.com/repos/nixos/nixpkgs/commits/refs/pull/324549/merge': HTTP error 422

       response body:

       {
         "message": "No commit found for SHA: refs/pull/324549/merge",
         "documentation_url": "https://docs.github.com/rest/commits/commits#get-a-commit",
         "status": "422"
       }
```
Am I doing something wrong?
