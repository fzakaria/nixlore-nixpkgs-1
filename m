From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 14:20:07 +0000
Message-ID: <301780.c2039927910@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2039927910
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge thanks for the advice ! I am sorry to ask more if you now but I am not sure how to accomplish your 2 later points:

>  probably can be relaxed based on stdenv.hostPlatform . 

 Do you have an example to link ? I see that av512 is recorded at lib/systems/architectures.nix 

> The deprecated cudaPackages.cudatoolkit shouldn't be mixed with the splayed cuda packages like cuda_cudart 

first time I see the word `splayed` sry, does this mean I should remove cuda_cudart from the list ?
