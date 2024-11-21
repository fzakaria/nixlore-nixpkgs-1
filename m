From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix x64 darwin build
Date: Thu, 21 Nov 2024 05:55:39 +0000
Message-ID: <357765.c2490140461@nixpkgs.nixlore.dev>
In-Reply-To: <357765@nixpkgs.nixlore.dev>
References: <357765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357765#issuecomment-2490140461
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This came up in #357222 – might be better to just use the macOS 11 SDK for Tk across the board and drop the condition?

sure. this change probably breaks tk-8_5 anyway. will remove condition, and build tk-8_5, tk-9 and tk-8_6.
