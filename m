From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buttermanager: init at 2.5.1
Date: Tue, 26 Dec 2023 18:10:25 +0000
Message-ID: <276937.r1796516987@nixpkgs.nixlore.dev>
In-Reply-To: <276937@nixpkgs.nixlore.dev>
References: <276937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276937#pullrequestreview-1796516987
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should add xorg to the top and then add the buildInputs like this:
```
buildInputs = [
  xorg.libxcb
  qt5.wrapQtAppsHook
];
```
Then you can remove the postInstall.
