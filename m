From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kikit
Date: Wed, 31 Jul 2024 13:00:12 +0000
Message-ID: <325220.c2260469577@nixpkgs.nixlore.dev>
In-Reply-To: <325220@nixpkgs.nixlore.dev>
References: <325220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325220#issuecomment-2260469577
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I checked it again recently, and this time it seems that wx-python is causing the problem:

You can pin python to 3.11 as we did for example [for grass](https://github.com/NixOS/nixpkgs/pull/325731/commits/1e0e33c132dbc1ddb852a3bcb6a6429087060321)
