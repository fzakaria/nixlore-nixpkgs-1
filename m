From: "jimmythedog" <jimmythedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD cannot install its dependencies on startup
Date: Tue, 19 Nov 2024 19:28:10 +0000
Message-ID: <357182.c2486574381@nixpkgs.nixlore.dev>
In-Reply-To: <357182@nixpkgs.nixlore.dev>
References: <357182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357182#issuecomment-2486574381
X-GitHub-Login: jimmythedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @srounce , thanks for the reply

- `~/.local/share/FreeCAD` itself is `drwxr-xr-x`
- `~/.local/share/FreeCAD/webdata` and its subdirs are `drwx------`
- all other `~/.local/share/FreeCAD` subdirs are `drwxr-xr-x`
- all dirs are owned by myself
