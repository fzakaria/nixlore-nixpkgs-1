From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk: fix x64 darwin build
Date: Thu, 21 Nov 2024 05:52:01 +0000
Message-ID: <357765.c2490136553@nixpkgs.nixlore.dev>
In-Reply-To: <357765@nixpkgs.nixlore.dev>
References: <357765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357765#issuecomment-2490136553
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This came up in https://github.com/NixOS/nixpkgs/pull/357222 – might be better to just use the macOS 11 SDK for Tk across the board and drop the condition?
