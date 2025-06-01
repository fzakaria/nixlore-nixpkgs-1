From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluemail: Can't launch without `--disable-gpu-sandbox` command line argument
Date: Sun, 01 Jun 2025 08:00:34 +0000
Message-ID: <410999.c2926770146@nixpkgs.nixlore.dev>
In-Reply-To: <410999@nixpkgs.nixlore.dev>
References: <410999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410999#issuecomment-2926770146
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bluemail is a binary package, so it is a bit more difficult. The official deb and rpm packages haven't been updated for at least a year, so you would need to replace the package's Electron with a newer Electron version. Which won't actually work, since the package uses a compiled extension (a spellchecker).

I think the best approach would be to ask BlueMail to release a new Linux build, with a newer Electron version. Then it would be trivial to update our package.
