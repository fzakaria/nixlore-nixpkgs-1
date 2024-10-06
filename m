From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: fix username typo
Date: Sun, 06 Oct 2024 10:09:21 +0000
Message-ID: <346773.c2395378679@nixpkgs.nixlore.dev>
In-Reply-To: <346773@nixpkgs.nixlore.dev>
References: <346773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346773#issuecomment-2395378679
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So  as far as I can see that should fix a thing if someone is doing like

```
users.users.foo = {
   name = "bar";
   ....
 };
```
Atm it should create a folder called "foo" for a user named "bar", which might be not the desired result.

To I find the scenario of that mixing quite strange.
