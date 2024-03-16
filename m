From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris: Source login prompts are blank
Date: Sat, 16 Mar 2024 20:40:30 +0000
Message-ID: <296496.c2002123888@nixpkgs.nixlore.dev>
In-Reply-To: <296496@nixpkgs.nixlore.dev>
References: <296496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296496#issuecomment-2002123888
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was discussed in the upstream: https://github.com/lutris/lutris/issues/3965
The workaround is setting `WEBKIT_DISABLE_COMPOSITING_MODE=1`.
