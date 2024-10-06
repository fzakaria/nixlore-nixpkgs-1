From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.32.0 -> 1.32.1
Date: Sun, 06 Oct 2024 22:18:30 +0000
Message-ID: <346328.c2395606050@nixpkgs.nixlore.dev>
In-Reply-To: <346328@nixpkgs.nixlore.dev>
References: <346328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346328#issuecomment-2395606050
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backup support in module would be really nice :-)

Read through the backup code, isn't really useful for us. It's more a hack for those environments without a working sqlite3 binary.
