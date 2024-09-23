From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klayout segfault
Date: Mon, 23 Sep 2024 14:00:21 +0000
Message-ID: <343946.c2368358580@nixpkgs.nixlore.dev>
In-Reply-To: <343946@nixpkgs.nixlore.dev>
References: <343946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343946#issuecomment-2368358580
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced: 

 - system: `"aarch64-linux"`
 - host os: `Linux 6.8.0-45-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---

@widlarizer  I tried `nix run github:nixos/nixpkgs/nixos-24.05#klayout` and that works fine- I pin our EDA stuff on a stable version precisely because things like this happen on unstable :)

I'm guessing there was a bad ruby update or something.
