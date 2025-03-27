From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapscii: mark as broken
Date: Thu, 27 Mar 2025 13:18:52 +0000
Message-ID: <393712.c2758017146@nixpkgs.nixlore.dev>
In-Reply-To: <393712@nixpkgs.nixlore.dev>
References: <393712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393712#issuecomment-2758017146
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also add this instead

```nix
  # remove broken links to build tools
  postInstall = ''
    rm -r $out/lib/node_modules/mapscii/node_modules/.bin
  '';
```
