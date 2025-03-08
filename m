From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sat, 08 Mar 2025 21:16:48 +0000
Message-ID: <386878.c2708490558@nixpkgs.nixlore.dev>
In-Reply-To: <386878@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#issuecomment-2708490558
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind using runTest for the nixos tests? See https://github.com/NixOS/nixpkgs/issues/386873

Done. I think :-)

> And as the comment on top of ids.nix indicates, allocating new ids is strongly discouraged in favour of using dynamic users. You can use systemd credentials to pass any secrets into the service with the right access permissions.

Unfortunately, I can't picture how this would work. It looks like credentials would get put in `$CREDENTIALS_DIRECTORY`, but openbao requires an absolute path in the config file.
