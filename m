From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 08:54:23 +0000
Message-ID: <305920.c2068852635@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2068852635
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
8 packages failed to build:
rocmPackages.hipblas rocmPackages.hipsolver rocmPackages.miopen rocmPackages.rocalution rocmPackages.rocblas rocmPackages.rocprofiler rocmPackages.rocsolver zluda
```
This is concerning :sweat_smile: 
I'm currently building `ollama` on this branch since that's what I've used to test things
