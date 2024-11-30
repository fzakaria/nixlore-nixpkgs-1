From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/eval: add markdown of added, removed and changed
Date: Sat, 30 Nov 2024 14:15:13 +0000
Message-ID: <360339.c2508975483@nixpkgs.nixlore.dev>
In-Reply-To: <360339@nixpkgs.nixlore.dev>
References: <360339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360339#issuecomment-2508975483
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ jq -r '.attrdiff | to_entries[] | "## \(.key | ascii_upcase) \(.value | length | tostring)", "- \(.value[])"'
## ADDED 0
## REMOVED 0
## CHANGED 5
- hello
- tests.checkpointBuildTools
- tests.config.allowPkgsInPermittedInsecurePackages
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
```

Can produce very similar result to https://github.com/NixOS/nixpkgs/pull/360339#discussion_r1864254042

---

## ADDED 0
## REMOVED 0
## CHANGED 5
- hello
- tests.checkpointBuildTools
- tests.config.allowPkgsInPermittedInsecurePackages
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
