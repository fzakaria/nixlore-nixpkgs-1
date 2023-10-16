From: "fabian-thomas" <fabian-thomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Mon, 16 Oct 2023 11:33:33 +0000
Message-ID: <261085.c1764275739@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1764275739
X-GitHub-Login: fabian-thomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not provide a secretKeyFile attribute similar to services.paperless.passwordFile?
