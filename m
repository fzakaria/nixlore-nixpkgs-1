From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: avoid using finalAttrs.pname
Date: Thu, 06 Mar 2025 21:07:29 +0000
Message-ID: <387725.c2704943777@nixpkgs.nixlore.dev>
In-Reply-To: <387725@nixpkgs.nixlore.dev>
References: <387725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387725#issuecomment-2704943777
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I count on you for the next step:

```
❯ rg -c 'repo = pname;' | wc -l
3488
```

:laughing:
