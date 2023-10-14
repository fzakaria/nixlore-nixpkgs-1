From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Sat, 14 Oct 2023 16:21:23 +0000
Message-ID: <261085.c1763031821@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1763031821
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I thought about this a bit more I think I could use systemd's `EnvironmentFile` to load the secret safely (from sops-nix). That the "path of least resistance" is rather unsafe is still suboptimal though, in my opinion.
