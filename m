From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Mon, 19 May 2025 00:05:47 +0000
Message-ID: <408555.c2889292531@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#issuecomment-2889292531
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nixpkgs-review` is running. Will update once it is finished.
> 
> Actually, since nothing is depending on this new package, I am not sure whether `nixpkgs-review` is relevant.

```console
--------- Report for 'x86_64-linux' ---------
4 packages marked as broken and skipped:
python312Packages.bentoml python312Packages.bentoml.dist python313Packages.bentoml python313Packages.bentoml.dist

2 packages failed to build:
xpraWithNvenc xpraWithNvenc.dist
```

I think the 2 failures are not related to this PR.
