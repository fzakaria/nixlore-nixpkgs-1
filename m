From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: argument list too long (error 7)
Date: Wed, 12 Jun 2024 15:06:13 +0000
Message-ID: <319321.c2163278776@nixpkgs.nixlore.dev>
In-Reply-To: <319321@nixpkgs.nixlore.dev>
References: <319321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319321#issuecomment-2163278776
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you run the command in terminal?

You can copy the text by doing the following:

1. Press `Ctrl`-`Shift`-`I` to open GTK Inspector.
2. Select the _Objects_ tag in _Inspector_ header bar.
3. Click the _Select an Object_ button in _Inspector_ header bar (looks like crosshair).
4. Click the error text (the whole window will be highlighted in blue).
5. Select the _Properties_ tab in _Inspector_ sidebar.
6. Find `visible` property in the table.
7. Toggle it off by clicking the checkbox in _Value_ column.
8. Click the  _Select an Object_ button again.
9. Click the error text (this time, only the error text block will be highlighted).
10. Find the `label` property in the table.
11. Copy the text in the text entry in the _Value_ column.
