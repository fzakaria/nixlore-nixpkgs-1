From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agenix-cli: 0.1.0 -> 0.1.1
Date: Sun, 06 Apr 2025 10:17:55 +0000
Message-ID: <396517.c2781348097@nixpkgs.nixlore.dev>
In-Reply-To: <396517@nixpkgs.nixlore.dev>
References: <396517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396517#issuecomment-2781348097
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it's a bit broken
> 
> ```
> $ agenix --help
> error: unexpected argument found
> $ agenix help
> Error:
>    0: Failed to find config root
> 
> Location:
>    src/cli.rs:216
> ```
> 
> Opened [ryantm/agenix#319](https://github.com/ryantm/agenix/issues/319)

Interesting, other flags like --verbose works.
