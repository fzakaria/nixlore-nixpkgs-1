From: "brumik" <brumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Fri, 21 Feb 2025 18:27:55 +0000
Message-ID: <289473.c2675264029@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-2675264029
X-GitHub-Login: brumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to add here that the backup script only backs up sqllite database. Meaning if you had attachments, they will be lost (like certs or keys). You **have to** back up those files too. If we add a backup script it should do a complete job since it can be misleading.
