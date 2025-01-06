From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-24.11] deepin desktop environment: 2024.12 update
Date: Mon, 06 Jan 2025 09:59:59 +0000
Message-ID: <371369.c2572767697@nixpkgs.nixlore.dev>
In-Reply-To: <371369@nixpkgs.nixlore.dev>
References: <371369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371369#issuecomment-2572767697
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is enough to fix build. However, the dde-shell plugin is prone to crash in qt 6.8., it's better to has https://github.com/NixOS/nixpkgs/pull/370520 (still in `staging`)
