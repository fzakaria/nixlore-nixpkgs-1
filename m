From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.langcodes: 3.3.0 -> 3.4.0
Date: Thu, 06 Jun 2024 10:42:01 +0000
Message-ID: <317702.c2151963228@nixpkgs.nixlore.dev>
In-Reply-To: <317702@nixpkgs.nixlore.dev>
References: <317702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317702#issuecomment-2151963228
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure about the meaning of this line:
> 
> ```nix
> disabled = pythonOlder "3.8";
> ```
> 
> If >= 3.11 is available, is this line meaningful?

I am not quite sure why `disabled = pythonOlder "3.8";` is added. i think we just try to match what is listed in the `pyproject.toml` as the python lower bound even if that python version is no longer in nixpkgs. some people add it and some don't.
