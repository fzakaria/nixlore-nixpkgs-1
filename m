From: "hyshka" <hyshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psitransfer: 2.1.2 -> 2.2.0
Date: Mon, 06 May 2024 14:43:56 +0000
Message-ID: <307185.c2096205830@nixpkgs.nixlore.dev>
In-Reply-To: <307185@nixpkgs.nixlore.dev>
References: <307185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307185#issuecomment-2096205830
X-GitHub-Login: hyshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle I think you just need to set the `PSITRANSFER_UPLOAD_DIR` environment variable when starting the service locally. Otherwise, I think it's trying to create a folder in `/nix`.
