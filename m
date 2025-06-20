From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nominatim: 4.4.0 -> 5.1.0
Date: Fri, 20 Jun 2025 08:27:04 +0000
Message-ID: <417561.c2990255042@nixpkgs.nixlore.dev>
In-Reply-To: <417561@nixpkgs.nixlore.dev>
References: <417561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417561#issuecomment-2990255042
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch , thank you very much for review. 

I had to move this PR back to draft, because while writing Nominatim module and test I discovered that installation of `paths.py` and `config.py` might not be correct. Will verify and fix that and ask for review again.
