From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add dark mode and other styling improvements
Date: Thu, 29 May 2025 10:00:36 +0000
Message-ID: <400012.c2918909761@nixpkgs.nixlore.dev>
In-Reply-To: <400012@nixpkgs.nixlore.dev>
References: <400012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400012#issuecomment-2918909761
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Roboto font has been updated from version 2 to 3 in https://github.com/NixOS/nixpkgs/pull/389195 and the font's `web` directory doesn't exist any longer. Therefore, the following commands might be copying something that doesn't exist any longer:

```
cp ${pkgs.roboto.src}/web/Roboto\[ital\,wdth\,wght\].ttf "$dst/Roboto.ttf"
```
