From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Wed, 12 Feb 2025 15:19:57 +0000
Message-ID: <379764.c2654034625@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-2654034625
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to programmatically add or remove strings to this list. (loosely related to #380601 )

But this gives nix is not defined error:
```
nix.settings.system-features = lib.mkForce nix.settings.system-features ++ [ "custom-feature" ];
```

Is there a way to remove or add an single item to this list without redefining from scratch?
