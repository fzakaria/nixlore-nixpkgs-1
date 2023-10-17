From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: provide a way to set `PAPERLESS_SECRET_KEY` safely
Date: Tue, 17 Oct 2023 12:34:31 +0000
Message-ID: <261085.c1766328039@nixpkgs.nixlore.dev>
In-Reply-To: <261085@nixpkgs.nixlore.dev>
References: <261085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261085#issuecomment-1766328039
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way that I handle this typically is to create a file on disk during the first startup and then use an exported environment variable every time.

This is the solution, that should be implemented. It fixes the situation for everyone and makes it an implementation detail, not another pointless setting.
