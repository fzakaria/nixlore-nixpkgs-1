From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pixelflasher: init at 7.11.1.0
Date: Fri, 13 Dec 2024 09:11:34 +0000
Message-ID: <336191.c2540944064@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191#issuecomment-2540944064
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build fails. Please fix or mark as broken.
```
FileNotFoundError: [Errno 2] No such file or directory: 'arch'
chmod: cannot access 'dist/PixelFlasher.app/Contents/MacOS/PixelFlasher': No such file or directory
build.sh: line 56: create-dmg: command not found
mv: cannot stat 'PixelFlasher 7.6.0.0.dmg': No such file or directory
```
