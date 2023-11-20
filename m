From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copier: 8.1.0 -> 8.3.0
Date: Mon, 20 Nov 2023 16:44:25 +0000
Message-ID: <268738.c1819435893@nixpkgs.nixlore.dev>
In-Reply-To: <268738@nixpkgs.nixlore.dev>
References: <268738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268738#issuecomment-1819435893
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is reading this, looking for a work around, here's how you can run the latest `copier` with Nix:

```
nix run github:copier-org/copier -- --version
```

since fortunately upstream already packages their software with Nix.
