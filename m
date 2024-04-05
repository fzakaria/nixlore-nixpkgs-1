From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 12:17:09 +0000
Message-ID: <301780.c2039650911@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780#issuecomment-2039650911
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's more common that we just change the default in the lambda:

https://github.com/NixOS/nixpkgs/blob/534ff282fc62dddb26aaa16ae34e3ba8ac045b2d/pkgs/by-name/lo/local-ai/package.nix#L34

```suggestion
? config.cudaSupport
```
