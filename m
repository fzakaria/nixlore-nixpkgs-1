From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minbrowser: init at 1.34.1
Date: Wed, 12 Mar 2025 10:01:47 +0000
Message-ID: <387603.r2677796855@nixpkgs.nixlore.dev>
In-Reply-To: <387603@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603#pullrequestreview-2677796855
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output looks odd
```
└── usr
    └── share
        ├── applications
        │   └── min.desktop
        ├── doc
        │   └── min
        │       └── changelog.gz
        └── icons
            └── hicolor
                └── 256x256
                    └── apps
                        └── min.png
```
Please move $out/usr/share to $out/share.
And make sure $out/bin/min is a symlink to $out/opt/Min/min
