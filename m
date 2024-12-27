From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-qt: fix build
Date: Fri, 27 Dec 2024 14:38:50 +0000
Message-ID: <366195.c2563762224@nixpkgs.nixlore.dev>
In-Reply-To: <366195@nixpkgs.nixlore.dev>
References: <366195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366195#issuecomment-2563762224
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pyqt6 bump was backported to current stable (https://github.com/NixOS/nixpkgs/pull/364735#issuecomment-2543904655), so this is still broken there. Backporting this to stable too.
