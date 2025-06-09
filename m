From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: Fix type of args option
Date: Mon, 09 Jun 2025 14:51:20 +0000
Message-ID: <413029.c2956032681@nixpkgs.nixlore.dev>
In-Reply-To: <413029@nixpkgs.nixlore.dev>
References: <413029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413029#issuecomment-2956032681
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently breaks but should result in the `--local` flag:

Undocumented argument?

```
Incorrect Usage: flag provided but not defined: -local
```

--help and manpage don't mention this argument either.
