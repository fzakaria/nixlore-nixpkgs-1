From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add auto-update script for hexfiend
Date: Fri, 26 Jul 2024 00:49:05 +0000
Message-ID: <302391.c2251740818@nixpkgs.nixlore.dev>
In-Reply-To: <302391@nixpkgs.nixlore.dev>
References: <302391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302391#issuecomment-2251740818
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no other than me not knowing what I'm doing haha.
From what I can see from other examples I would just need to change what I did here to 
```nix
passthru.updateScript = nix-update-script { };
```

While including nix-update-script as an input. Is that correct?
