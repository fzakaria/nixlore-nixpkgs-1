From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Mon, 26 Jan 2026 17:56:40 +0000
Message-ID: <354032.c3800900450@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-3800900450
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR (schromp's clone) is working for me. With netbird-relay 0.64.1 (recently merged:  https://github.com/NixOS/nixpkgs/pull/483538) coturn is not required at all. That seems to simplify things significantly.

My config (hacked together, can probably be simplified):
https://gist.github.com/bct/d860702d49540bdf34dff80f468fecea
