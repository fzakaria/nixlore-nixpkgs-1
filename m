From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesnooze: init at 1.2
Date: Wed, 30 Apr 2025 16:14:11 +0000
Message-ID: <402594.c2842524404@nixpkgs.nixlore.dev>
In-Reply-To: <402594@nixpkgs.nixlore.dev>
References: <402594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402594#issuecomment-2842524404
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM - there are no `passthru.tests` in this derivation, hence the pending 4 checks can be safely ignored.

```bash
nix eval github:craigfurman/nixpkgs/init-bluesnooze#bluesnooze.passthru --json
```

yields an empty object / attrSet
