From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] armagetronad.*: 0.2.9.1.1 -> 0.2.9.2.3
Date: Thu, 21 Mar 2024 02:48:56 +0000
Message-ID: <284626.c2011091682@nixpkgs.nixlore.dev>
In-Reply-To: <284626@nixpkgs.nixlore.dev>
References: <284626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284626#issuecomment-2011091682
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I added a commit bumping version due to upstream updates and fixing the integration tests. A lot of them are failing to build treewide with:

```
error:
       … from call site

         at «none»:0: (source not available)

       error: function 'anonymous lambda' called without required argument 'system'

       at /home/numinit/projects/nix/nixpkgs/nixos/tests/make-test-python.nix:1:4:

            1| f: {
             |    ^
            2|   system,
```
