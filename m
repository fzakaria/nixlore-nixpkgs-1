From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 23.0.1 -> 23.0.3
Date: Sat, 20 Jan 2024 21:44:27 +0000
Message-ID: <274478.c1902272105@nixpkgs.nixlore.dev>
In-Reply-To: <274478@nixpkgs.nixlore.dev>
References: <274478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274478#issuecomment-1902272105
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed due to a breaking upstream change: https://www.keycloak.org/docs/latest/release_notes/index.html#passthrough-proxy-mode-changes and our doc need to be updated.
