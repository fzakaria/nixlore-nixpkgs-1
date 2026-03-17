From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts-color-emoji: TTF file is broken / incompatible with some apps
Date: Tue, 17 Mar 2026 09:32:04 +0000
Message-ID: <396793.c4073551842@nixpkgs.nixlore.dev>
In-Reply-To: <396793@nixpkgs.nixlore.dev>
References: <396793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396793#issuecomment-4073551842
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue; just ran into it. Like for others, `useEmbeddedBitmaps = true` fixed it.
