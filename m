From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_22 on darwin
Date: Mon, 28 Oct 2024 18:44:11 +0000
Message-ID: <350410.c2442360386@nixpkgs.nixlore.dev>
In-Reply-To: <350410@nixpkgs.nixlore.dev>
References: <350410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350410#issuecomment-2442360386
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am attaching the build log for Nodejs 22.10.0 on Nixpkgs commit ID `e87b505f5121ae4cd00f3c70987b690b737fc2b3`.
[nodejs-22.10.0-build.log](https://github.com/user-attachments/files/17547433/nodejs-22.10.0-build.log)

My system:

```
% nix-shell -p nix-info --run "nix-info -m" --extra-experimental-features flakes
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.0.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `not found`
```
