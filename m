From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mealie: 1.9.0 -> 1.11.0 + replace relative paths from source with nix store dir
Date: Tue, 30 Jul 2024 13:15:43 +0000
Message-ID: <331029.c2258326889@nixpkgs.nixlore.dev>
In-Reply-To: <331029@nixpkgs.nixlore.dev>
References: <331029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331029#issuecomment-2258326889
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie I would 100% agree with you (that's why I used the `config/` subdir before), but mealie expects the config file to be at `$PROJECT_DIR/alembic.ini`, so either we move it and set the `ALEMBIC_CONFIG_FILE` var, or we leave it at the root of the sources..
