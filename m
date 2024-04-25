From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `peek`: cannot run
Date: Thu, 25 Apr 2024 00:54:25 +0000
Message-ID: <303884.c2076116080@nixpkgs.nixlore.dev>
In-Reply-To: <303884@nixpkgs.nixlore.dev>
References: <303884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303884#issuecomment-2076116080
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out the problem. The window is initialized at the top left corner, which is not visible for my monitor layout. The window is not shown in GNOME's overview interface either, so I mistakenly thought the window did not appear.
