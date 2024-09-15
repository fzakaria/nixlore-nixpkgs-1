From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.1-unstable-2024-04-01 -> v1.6.0
Date: Sun, 15 Sep 2024 23:09:40 +0000
Message-ID: <342160.c2351826048@nixpkgs.nixlore.dev>
In-Reply-To: <342160@nixpkgs.nixlore.dev>
References: <342160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342160#issuecomment-2351826048
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think everyone does something like that once. I once ran a rebase and it somehow tagged in the past dozen unrelated commit authors. 🙃

You can avoid those dependency issues with `nixpkgs-review`.

Result of `nixpkgs-review pr 342160` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tere

So LGTM
