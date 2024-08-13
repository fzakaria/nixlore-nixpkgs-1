From: "firecat53" <firecat53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lubelogger runs but several features (image & document uploads, authentication, etc.) are non-functional
Date: Tue, 13 Aug 2024 14:10:47 +0000
Message-ID: <333954.c2286360016@nixpkgs.nixlore.dev>
In-Reply-To: <333954@nixpkgs.nixlore.dev>
References: <333954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333954#issuecomment-2286360016
X-GitHub-Login: firecat53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without writing a module, could you add symlinks during the packaging process to wwwroot/{temp,documents,images...} and /root/.aspnet/Data-Proection-Keys that point to XDG_DATA_HOME (/var/lib/lubelogger/xxx or ~/.local/share/lubelogger/xxx) ?
