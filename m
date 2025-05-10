From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clicking on "Documentation" in Kickoff opens unrelated program Hydrogen
Date: Sat, 10 May 2025 15:12:33 +0000
Message-ID: <393884.c2868957886@nixpkgs.nixlore.dev>
In-Reply-To: <393884@nixpkgs.nixlore.dev>
References: <393884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393884#issuecomment-2868957886
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `hydrogen`'s desktop entry includes `MimeType=text/xml;`, this seems likely to be a plain old filetype association mixup.
