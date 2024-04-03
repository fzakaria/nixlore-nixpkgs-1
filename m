From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui_beta: 8.10.28-11 -> 8.10.28-21 + refactor
Date: Wed, 03 Apr 2024 12:57:39 +0000
Message-ID: <295926.c2034536395@nixpkgs.nixlore.dev>
In-Reply-To: <295926@nixpkgs.nixlore.dev>
References: <295926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295926#issuecomment-2034536395
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fully certain but I would assume: 

```
security.wrappers."1Password-KeyringHelper" = lib.mkForce {};
```

or setting `security.wrappers."1Password-KeyringHelper".source` to a dummy path.
