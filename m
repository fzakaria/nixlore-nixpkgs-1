From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: fix on x86_64-darwin
Date: Fri, 03 Jan 2025 02:37:11 +0000
Message-ID: <353160.c2568625096@nixpkgs.nixlore.dev>
In-Reply-To: <353160@nixpkgs.nixlore.dev>
References: <353160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353160#issuecomment-2568625096
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m curious why the macOS 15 SDK was chosen? I don’t see any checks for SDKs newer than macOS 11 in the source code. (Just checking if this should be reverted entirely now that the default is 11, or if the macOS 15 SDK was chosen because it adds some functionality that I missed.)
