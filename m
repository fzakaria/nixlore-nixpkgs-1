From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: update configuration format
Date: Mon, 03 Feb 2025 18:59:07 +0000
Message-ID: <379151.c2631815236@nixpkgs.nixlore.dev>
In-Reply-To: <379151@nixpkgs.nixlore.dev>
References: <379151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379151#issuecomment-2631815236
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also change the commit. It could be squashed, but in an ideal case you follow the contribution rules. If we are being *really* nitpicky, a good and descriptive commit message would not go amiss.


Additionally, I am not exactly sure if this is enforced but the title and commit should be all lowercase: 
```diff
- NixOS/picom: Update configuration format
+ nixos/picom: update configuration format
```
