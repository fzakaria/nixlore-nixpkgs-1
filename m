From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings commandLineArgs on an overlay for vscode breaks the ability to open files thru the cli with it
Date: Sat, 23 Nov 2024 14:37:35 +0000
Message-ID: <357956.c2495499900@nixpkgs.nixlore.dev>
In-Reply-To: <357956@nixpkgs.nixlore.dev>
References: <357956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357956#issuecomment-2495499900
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like a vscode bug, I was able to reproduce this with the same flag. (`--disable-font-subpixel-positioning`)

Could you report this upstream?
