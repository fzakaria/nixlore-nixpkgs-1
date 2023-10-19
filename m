From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Thu, 19 Oct 2023 14:17:22 +0000
Message-ID: <261085.c1771087340@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1771087340
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is possible to set `PAPERLESS_SECRET_KEY_FILE` (see [paperless-ngx/paperless-ngx#1034](https://github.com/paperless-ngx/paperless-ngx/pull/1034)) if our package uses the docker-entrypoint.sh.

I did not double check, but I strongly assume that the nix package is not using the docker entrypoint script. `paperless-ngx` is a "standard" buildPythonApplication without any reference to docker. See: https://github.com/NixOS/nixpkgs/blob/ca012a02bf8327be9e488546faecae5e05d7d749/pkgs/applications/office/paperless-ngx/default.nix#L88
