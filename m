From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/by-name: rewrite hashes in SRI format
Date: Sun, 15 Sep 2024 11:34:05 +0000
Message-ID: <341924.c2351550017@nixpkgs.nixlore.dev>
In-Reply-To: <341924@nixpkgs.nixlore.dev>
References: <341924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341924#issuecomment-2351550017
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen and @ulrikstrid, `azure-cli` is one package I didn't touch since that would break the extensions' update script; I tried modifying it to implement SRI format, but `jq` is pretty inconvenient for handling binary data (even just to hex-decode then base64-encode)

Would you be open to a PR just rewriting the update script (in Python or such) ?  As a bonus, that could help replace `commit-update-hunks.sh` with something more sound.
