From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Wed, 02 Jul 2025 22:03:21 +0000
Message-ID: <419604.c3029442623@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3029442623
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `--no-cache` is strictly necessary, else I get another hash after every run.

I reverted the hash back and added the `--force` flag to `bun install`. I'm not completely sure if that helps. My hash is pretty consistent, but it was also before adding the `--force` flag. The help sais

```
-f, --force    Always request the latest versions from the registry & reinstall all dependencies
```
