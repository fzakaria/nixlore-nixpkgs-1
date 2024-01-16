From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Tue, 16 Jan 2024 19:19:45 +0000
Message-ID: <278969.c1894366428@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1894366428
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would first consider generating a static nvidia.yaml, described in the Nix language?

Do you mean having something like:

```
virtualisation.containers.cdi = ''
---
cdiVersion: 0.5.0
...
'';
```

Or, do you mean literally having "typed" CDI settings? I would say the latter is not worth the effort. Just double checking if we are on the same page.
