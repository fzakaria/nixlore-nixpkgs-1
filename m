From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 01 Dec 2024 06:20:57 +0000
Message-ID: <350069.c2509594177@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2509594177
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have this imported in my flake as an overlay so I have to seperately turn on cudaSupport for PassiveLemon's fork of nixpkgs. I don't know what you do, but maybe you also have to manually turn it on somewhere? Cause wivrn only shows nvenc greyed out when it isnt built with cudaSupport

AH that would do it.. I'm importing the PR in the same way. How did you turn it on for the PR version of nixpkgs?

Also on another note.. I notice when I directly add the package files into my flake and add the package itself as an overlay, it tells me it's missing `CUDA_TOOLKIT_ROOT_DIR` for CMake 👀 

How im overlaying the package itself
![image](https://github.com/user-attachments/assets/29ef1e7b-eac0-42c9-8d3f-8ab3239811e5)
