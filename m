From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Sat, 29 Mar 2025 21:10:02 +0000
Message-ID: <392837.c2764243870@nixpkgs.nixlore.dev>
In-Reply-To: <392837@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#issuecomment-2764243870
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"all" is a string too, and it needs a comma after it, accidentally removed it while typing. Also add a `v1` directory for the entries which I forgot to add in the previous comment 😅 (added it now)

Also make sure you have `$XDG_STATE_HOME/cosmic/com.system76.CosmicBackground/v1/wallpapers`. It is automatically generated when using COSMIC, but I don't think it is when not.

with the wallpapers, for example:

```ron
[
    ("HDMI-A-1", Path("/nix/store/iy6yzd8bybnf5yxad3h1md9gcyfqryd8-source/wallpapers/desktop/by-theme/catppuccin/mocha/digital-art/eclipse.png")),
]
```

Additionally, if you want to configure it declaratively, you can use [cosmic-manager](https://github.com/HeitorAugustoLN/cosmic-manager).
