From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_curtail:_1.3.1_=E2=86=92_1.8.0?=
Date: Thu, 11 Jan 2024 23:48:45 +0000
Message-ID: <280348.c1888146486@nixpkgs.nixlore.dev>
In-Reply-To: <280348@nixpkgs.nixlore.dev>
References: <280348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280348#issuecomment-1888146486
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistently fails to compress, error `ERROR:root:Command 'pngquant --quality=0-90 -f "<filepath>" --output "<filepath>" && oxipng -o 2 -i 1 "<filepath>" --out "<filepath>" --preserve' returned non-zero exit status 127.` is logged in the console.
