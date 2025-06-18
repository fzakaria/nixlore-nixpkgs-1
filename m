From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Wed, 18 Jun 2025 16:36:26 +0000
Message-ID: <417630.c2984952831@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2984952831
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh nice. If it the patch can, you could apply that PR as a patch until a release is made with it merged with `fetchPatch2`. Something like:
```nix
patches = [ 
  (fetchPatch2 {
    url = "https://patch-diff.githubusercontent.com/raw/structurizr/cli/pull/175.patch";
    hash = "";
  })
];
```
