From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Tue, 27 May 2025 15:28:07 +0000
Message-ID: <289473.c2913014491@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-2913014491
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just because i got a direct question: my current workaround is to leave `services.vaultwarden.backupDir = null` and have manual hook that will do the same as the modules backup script before my back program runs

the only big drawback is, that i have to watch for changes and update my hook in case there are any (if i fail on that, backup might be incomplete)
