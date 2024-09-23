From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ruby_3_3`: LoadError: linked to incompatible libruby-3.3.4.so.3.3
Date: Mon, 23 Sep 2024 09:33:26 +0000
Message-ID: <343922.c2367685490@nixpkgs.nixlore.dev>
In-Reply-To: <343922@nixpkgs.nixlore.dev>
References: <343922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343922#issuecomment-2367685490
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me 

```
nix-shell -p ruby_3_3 --run 'bundle init && bundle add stringio'
Writing new Gemfile to /home/kirillvr/Gemfile
Fetching gem metadata from https://rubygems.org/.
Resolving dependencies...
Fetching gem metadata from https://rubygems.org/.
Resolving dependencies...
```

i am on unstable

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.11, NixOS, 24.11 (Vicuna), 24.11.20240921.40540dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/yqnfkr9pwy2kja1qnvinzlggc6pi7vyh-source`
```
