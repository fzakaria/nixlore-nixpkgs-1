From: "jq-bb" <jq-bb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgs.pulumi
Date: Thu, 21 Nov 2024 20:11:44 +0000
Message-ID: <351955.c2492171728@nixpkgs.nixlore.dev>
In-Reply-To: <351955@nixpkgs.nixlore.dev>
References: <351955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351955#issuecomment-2492171728
X-GitHub-Login: jq-bb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/nq8n90pl17dacp10k6ahi42igi26z5l8-pulumi-3.122.0.drv' failed with exit code 1;
       last 10 log lines:
       > Building subPackage ./backend
       > Building subPackage ./backend/display
       > Building subPackage ./backend/display/internal/terminal
       > Building subPackage ./backend/filestate
       > Building subPackage ./backend/httpstate
       > Building subPackage ./backend/httpstate/client
       > Building subPackage ./backend/state
       > Building subPackage ./cmd/pulumi
       > # github.com/pulumi/pulumi/pkg/v3/cmd/pulumi
       > link: github.com/pgavlin/text/internal/bytealg: invalid reference to internal/bytealg.MaxLen
       For full logs, run 'nix log /nix/store/nq8n90pl17dacp10k6ahi42igi26z5l8-pulumi-3.122.0.drv'.

```

```
nix-info -m               
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.6`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`

```

same issue on 24.11 branch
