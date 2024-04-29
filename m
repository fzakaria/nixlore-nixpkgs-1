From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: add fhs wrapper to run downloaded binaries
Date: Mon, 29 Apr 2024 17:58:08 +0000
Message-ID: <304039.c2083326232@nixpkgs.nixlore.dev>
In-Reply-To: <304039@nixpkgs.nixlore.dev>
References: <304039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304039#issuecomment-2083326232
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the problem was with stale `.local/share/firefoxpwa` and deleting it should fix the issue
