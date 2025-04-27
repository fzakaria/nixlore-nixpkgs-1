From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-alia: init at 0-unstable-2024-01-12
Date: Sun, 27 Apr 2025 13:17:06 +0000
Message-ID: <396746.c2833455322@nixpkgs.nixlore.dev>
In-Reply-To: <396746@nixpkgs.nixlore.dev>
References: <396746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396746#issuecomment-2833455322
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
    install -D -m444 -t $out/share/fonts/opentype instance_otf/*.otf
    install -D -m444 -t $out/share/fonts/truetype instance_ttf/*.ttf
    # …
```

These are going to the right spots. I have been using this in my system’s overlay since init here to be sure. I also separated webfonts & such since most default systems won’t be using WOFF2 webfonts on as their system fonts.
