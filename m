From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyaa: init at 0.9.1
Date: Tue, 25 Mar 2025 06:33:44 +0000
Message-ID: <392566.c2750226256@nixpkgs.nixlore.dev>
In-Reply-To: <392566@nixpkgs.nixlore.dev>
References: <392566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392566#issuecomment-2750226256
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May I ask why is finalAttrs being used? I've seen it in a lot of packages lately but I didn't really understood the reason for it yet.

See #315337, the tldr is that finalAttrs causes less issues when overriding a package and is more readable/less prone to errors because you're only bringing finalAttrs into scope instead of the entire contents of the attrset.
