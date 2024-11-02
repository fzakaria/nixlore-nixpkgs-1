From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Sat, 02 Nov 2024 03:06:42 +0000
Message-ID: <352621.c2452825136@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2452825136
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might need you @azuwis to double check me... but simply building scripting additions against `arm64` instead of `arm64e` got rid of the linker warning and seems to work for me...
https://github.com/user-attachments/assets/01cd3667-c655-45ad-8270-e822f47d0d7c
