From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastapi: fix name clash with fastapi-cli
Date: Tue, 03 Sep 2024 11:57:53 +0000
Message-ID: <338952.c2326339965@nixpkgs.nixlore.dev>
In-Reply-To: <338952@nixpkgs.nixlore.dev>
References: <338952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338952#issuecomment-2326339965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The script provided in the fastapi package is simply a wrapper around fastapi-cli that prints an error message when fastapi-cli is not installed.

according to that the functionality is in fastapi-cli, so we cannot just drop it.
