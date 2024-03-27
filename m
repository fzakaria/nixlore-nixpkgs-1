From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact not starting (Akonadi cannot be started)
Date: Wed, 27 Mar 2024 09:58:48 +0000
Message-ID: <299153.c2022358533@nixpkgs.nixlore.dev>
In-Reply-To: <299153@nixpkgs.nixlore.dev>
References: <299153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299153#issuecomment-2022358533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That Is this related to https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-1450355870?

Please try installing

```
kdePackages.akonadi
kdePackages.kdepim-runtime
```
