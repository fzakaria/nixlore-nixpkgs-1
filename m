From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pipewire: No sound card is recognized
Date: Wed, 30 Apr 2025 12:23:01 +0000
Message-ID: <402999.c2841802960@nixpkgs.nixlore.dev>
In-Reply-To: <402999@nixpkgs.nixlore.dev>
References: <402999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402999#issuecomment-2841802960
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that after I turn on
```
wireplumber.enable = true;
```
the problem is solved.
