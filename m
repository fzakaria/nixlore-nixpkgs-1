From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wofi: emojis not visible
Date: Wed, 23 Apr 2025 12:17:45 +0000
Message-ID: <401056.c2824097042@nixpkgs.nixlore.dev>
In-Reply-To: <401056@nixpkgs.nixlore.dev>
References: <401056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401056#issuecomment-2824097042
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![Image](https://github.com/user-attachments/assets/7330fdad-0752-4feb-ac66-c3ff00e4b987)
> 
> Works for me.

wofi-emoji depends on the style.css file to have an emoji font set in the fonts-families
Therefore wofi-emoji does not work out of the box.

For me the issue would be resolved if for example [stylix provides that](https://github.com/danth/stylix/pull/1160).
