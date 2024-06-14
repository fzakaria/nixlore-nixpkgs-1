From: "calebstewart" <calebstewart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.bash-language-server: remove attribute
Date: Fri, 14 Jun 2024 19:30:15 +0000
Message-ID: <319882.c2168636884@nixpkgs.nixlore.dev>
In-Reply-To: <319882@nixpkgs.nixlore.dev>
References: <319882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319882#issuecomment-2168636884
X-GitHub-Login: calebstewart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this now builds for me with:

```console
$ nix-shell -p nodePackages.bash-language-server -I nixpkgs='https://github.com/NyCodeGHG/nixpkgs/archive/1933c5e9e475eef4cab3e05e2368043a29980a9c.zip'
```

Thank you for the quick fix :)
