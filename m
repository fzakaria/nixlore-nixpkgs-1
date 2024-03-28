From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Man pages losing their colors starting from 23.11
Date: Thu, 28 Mar 2024 15:51:26 +0000
Message-ID: <299779.c2025549949@nixpkgs.nixlore.dev>
In-Reply-To: <299779@nixpkgs.nixlore.dev>
References: <299779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299779#issuecomment-2025549949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/42209822/590434ac-dcd3-423c-b18b-c58b892f8951)

Maybe there's something wrong with your terminal?

(Thanks for telling me about this hack anyway)

```
=> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-zen1, NixOS, 24.05 (Uakari), 24.05.20240314.d691274`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - nixpkgs: `/nix/store/9mf8fkjw3vw1gm4s6j5fqlwrv5wf2knf-source`
```
