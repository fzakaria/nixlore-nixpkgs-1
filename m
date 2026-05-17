From: "digtail" <digtail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 Digital Clock widget is missing KDE-PIM calendar integration
Date: Sun, 17 May 2026 19:50:19 +0000
Message-ID: <344025.c4472311754@nixpkgs.nixlore.dev>
In-Reply-To: <344025@nixpkgs.nixlore.dev>
References: <344025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344025#issuecomment-4472311754
X-GitHub-Login: digtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue because merkuro-calendar did not show any calendar source when trying to add a new calendar. after some debugging in the matrix chat the problem has been traced to missing .desktop files. adding this config solved that problem for me.
```
    environment.pathsToLink = [
      "/share/akonadi"
    ];
```
