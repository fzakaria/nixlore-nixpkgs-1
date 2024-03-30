From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Reformat all nix blocks in markdown files
Date: Sat, 30 Mar 2024 17:13:32 +0000
Message-ID: <299694.c2028311229@nixpkgs.nixlore.dev>
In-Reply-To: <299694@nixpkgs.nixlore.dev>
References: <299694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299694#issuecomment-2028311229
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki I strongly urge to avoid piling up syntax or mechanisms and just as strongly support @dasJ's suggestion: markdown already parses code blocks, and that can easily be leveraged for making the distinction at the presentation  layer with CSS (we do this successfully on nix.dev). It can, with slightly more effort, be used for extracting input-output-pairs for tests.

Example:
````
```nix
1 + 1
```

```console
2
```
````
We don't even have to fix that now. Should be enough to agree on a general direction and merge strict improvements on that path independently.
