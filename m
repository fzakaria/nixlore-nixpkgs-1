From: "jennifgcrl" <jennifgcrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Mon, 12 May 2025 14:24:56 +0000
Message-ID: <265438.c2872790603@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2872790603
X-GitHub-Login: jennifgcrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
      shellAliases = {
        r = ". .ranger-wrapped";
        ...
      };
```
seems to work for me
