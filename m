From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everdo: init at 1.9.0
Date: Thu, 16 May 2024 11:14:08 +0000
Message-ID: <311934.c2114946864@nixpkgs.nixlore.dev>
In-Reply-To: <311934@nixpkgs.nixlore.dev>
References: <311934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311934#issuecomment-2114946864
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For icon: `https://archive.org/download/everdo/everdo.png`

For desktop file, something like:

    desktopItem = makeDesktopItem {
      type = "Application";
      name = "everdo";
      desktopName = "Everdo";
      comment = "A productivity app for GTD (Getting Things Done)";
      icon = "everdo";
      exec = "everdo %u";
      categories = [ "Office" ];
    };
