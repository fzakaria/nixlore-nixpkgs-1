From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/localsend: init
Date: Sat, 01 Jun 2024 21:12:53 +0000
Message-ID: <311189.c2143591473@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189#issuecomment-2143591473
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the following error after I ran `nix build .#nixosTests.localsend`:
```
error: The option `nodes.machine.programs.localsend' does not exist. Definition values:
       - In `makeTest parameters':
           {
             enable = true;
             openFirewall = true;
           }
```
I am not sure why, but `nodes.machine.programs` does not have access to the `localsend` options I defined.
