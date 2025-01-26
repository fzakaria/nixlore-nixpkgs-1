From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: move to openexr_3
Date: Sun, 26 Jan 2025 14:50:08 +0000
Message-ID: <375166.c2614455704@nixpkgs.nixlore.dev>
In-Reply-To: <375166@nixpkgs.nixlore.dev>
References: <375166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375166#issuecomment-2614455704
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing as for libdevil : as apparently the good practice is not to have version number in override API, maybe we can just let https://github.com/NixOS/nixpkgs/pull/367406 do the switch?
