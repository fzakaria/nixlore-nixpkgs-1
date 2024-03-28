From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 09:08:52 +0000
Message-ID: <296679.c2024721804@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2024721804
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Daniel Thwaites ***@***.***> writes:

> The basic structure could be something like
>
> ```nix
> systemd.services = lib.genAttrs
>   [ "service-one" "service-two" ]
>   (name: {
>     serviceConfig = { };
>   });
> ```

Thanks, this will help me get started.

Just to reiterate, that will take time, and I'd prefer it to not hold
this PR back. If it is a blocker, I'd rather close the PR and come back
whenever I'm able to work out service segregation.
--
