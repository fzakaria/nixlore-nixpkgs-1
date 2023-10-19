From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Thu, 19 Oct 2023 12:55:43 +0000
Message-ID: <261085.c1770933760@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1770933760
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is possible to set `PAPERLESS_SECRET_KEY_FILE` (see https://github.com/paperless-ngx/paperless-ngx/pull/1034) if our package uses the docker-entrypoint.sh.
