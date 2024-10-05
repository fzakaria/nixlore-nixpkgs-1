From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.jupysql: 0.10.13 -> 0.10.14
Date: Sat, 05 Oct 2024 18:50:30 +0000
Message-ID: <346509.c2395156257@nixpkgs.nixlore.dev>
In-Reply-To: <346509@nixpkgs.nixlore.dev>
References: <346509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346509#issuecomment-2395156257
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on Python 3.12 due to:
error: js2py-0.74 not supported for interpreter python3.12

Trying on Python 3.11: tests of jupysql seem to be failing due to sqlalchemy or duckdb?
[xbr5icsx28rdkiyvgzvr7yl7qh2zn6sl-python3.11-jupysql-0.10.14.drv.log](https://github.com/user-attachments/files/17267163/xbr5icsx28rdkiyvgzvr7yl7qh2zn6sl-python3.11-jupysql-0.10.14.drv.log)
