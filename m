From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: refactor to use ophcrack
Date: Mon, 15 Jul 2024 22:02:31 +0000
Message-ID: <327030.c2229514187@nixpkgs.nixlore.dev>
In-Reply-To: <327030@nixpkgs.nixlore.dev>
References: <327030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327030#issuecomment-2229514187
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the order is still not right

at 9e6f504db61d27ea68c621811c902eacb5f2b388

if you try 
`nix-build -A ophcrack-cli`

```
       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "ophcrack" at /home/kirillvr/nixpkgs/pkgs/by-name/op/ophcrack-cli/package.nix:1, did you mean "pkcrack"?'

```
