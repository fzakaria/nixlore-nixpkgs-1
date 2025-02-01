From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: init at 0.11
Date: Sat, 01 Feb 2025 14:49:59 +0000
Message-ID: <373495.c2628981800@nixpkgs.nixlore.dev>
In-Reply-To: <373495@nixpkgs.nixlore.dev>
References: <373495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373495#issuecomment-2628981800
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Erethon good to know. Thanks. I tried updating this PR to use 0.12, but it looks like it needs a newer version of the `anthropic` dep:
```
> Checking runtime dependencies for llm_anthropic-0.12-py3-none-any.whl
>   - anthropic>=0.45.2 not satisfied by version 0.42.0
```
Looks like nixpkgs is still on anthropic `0.42.0`. I think we'd need to bring that forward first, and then we can update this. :-)
