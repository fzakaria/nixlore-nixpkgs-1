From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aider-chat: add optional dependencies for help and browser support
Date: Thu, 27 Mar 2025 17:58:11 +0000
Message-ID: <393339.c2758974619@nixpkgs.nixlore.dev>
In-Reply-To: <393339@nixpkgs.nixlore.dev>
References: <393339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393339#issuecomment-2758974619
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you could make `passthru.withOptional` a function with the parameters
> 
> ```
> {
>   withPlaywright ? false,
>   withBrowser ? false,
>   withHelp ? false,
>   withOptional ? false,
>   ...
> }
> ```
> 
> then you could concat your dependencies.

That's a pretty good idea, I've pushed the updated code, thanks for the feedback! Also added boto3 as an optional dependency as mentioned in #387315
