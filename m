From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu23: drop
Date: Tue, 01 Jul 2025 19:30:33 +0000
Message-ID: <421587.c3025259021@nixpkgs.nixlore.dev>
In-Reply-To: <421587@nixpkgs.nixlore.dev>
References: <421587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421587#issuecomment-3025259021
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an alias should be added to `top-level/aliases.nix`, something similar to:

```
zulu23 = throw "Zulu 23 has been removed as it has reached its end of life";
 ```
