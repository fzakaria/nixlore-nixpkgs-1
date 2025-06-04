From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.kanidm.serverSettings.db_path` is read-only
Date: Wed, 04 Jun 2025 00:11:28 +0000
Message-ID: <323674.c2937807209@nixpkgs.nixlore.dev>
In-Reply-To: <323674@nixpkgs.nixlore.dev>
References: <323674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323674#issuecomment-2937807209
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can (bind-)mount any path on top of /var/lib/kanidm, so this not a limitation in practice.
