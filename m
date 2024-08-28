From: "71zenith" <71zenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: add missing fonttools dependency
Date: Wed, 28 Aug 2024 05:56:42 +0000
Message-ID: <337512.c2314379584@nixpkgs.nixlore.dev>
In-Reply-To: <337512@nixpkgs.nixlore.dev>
References: <337512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337512#issuecomment-2314379584
X-GitHub-Login: 71zenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps
1. Download the [sample-epub](https://github.com/IDPF/epub3-samples/releases/download/20230704/accessible_epub_3.epub)
2. Open file in calibre. Right-click on the file and Click on "Edit Book"
3. Go to tools from the top menu and click "Manage Fonts"
4. Try to "Install font" and add any font file [e.g.](https://github.com/openmaptiles/fonts/raw/master/noto-sans/NotoSans-Regular.ttf). It will result with error such as
```
ERROR: Unhandled exception: <b>FileNotFoundError</b>:[Errno 2] No such file or directory: '/home/zen/.config/calibre/fonts/Poppins-Regular.ttf'
```
5. Now try the above with fonttools as a listed python dependency
