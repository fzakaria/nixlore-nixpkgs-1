From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell-gpt: add litellm in propagatedBuildInputs
Date: Mon, 03 Feb 2025 21:55:01 +0000
Message-ID: <377205.c2632173402@nixpkgs.nixlore.dev>
In-Reply-To: <377205@nixpkgs.nixlore.dev>
References: <377205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377205#issuecomment-2632173402
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only issue I got when adding this dependency is that now any execution leads to this warning:
> 
> ```
> /nix/store/faick5k40f2g3210clyk7sfb8wn71s6s-python3.12-pydantic-2.10.3/lib/python3.12/site-packages/pydantic/_internal/_config.py:345: UserWarning: Valid config keys have changed in V2:
> * 'fields' has been removed
>   warnings.warn(message, UserWarning)
> ```

@wd15 wondering if you know why this warning occurs, maybe we have to use another version of the dep to avoid having this?
