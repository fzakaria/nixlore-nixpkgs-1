From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Refactor update.sh to decrease manual work burden
Date: Mon, 17 Mar 2025 13:45:51 +0000
Message-ID: <387535.c2729570293@nixpkgs.nixlore.dev>
In-Reply-To: <387535@nixpkgs.nixlore.dev>
References: <387535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387535#issuecomment-2729570293
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been unable to get updater to work on my desktop or macbook. Not seeing the version file get detected.
```bash
./pkgs/applications/misc/1password-gui/update.sh
jq: error: Could not open file versions.json: No such file or directory
jq: error: Could not open file versions.json: No such file or directory
gpg: WARNING: unsafe permissions on homedir '/home/khaneliman/.gnupg'
gpg: key AC2D62742012EA22: public key "Code signing for 1Password <codesign@1password.com>" imported
gpg: Total number processed: 1
gpg:               imported: 1
error: unable to download 'https://downloads.1password.com/linux/tar/stable/x86_64/1password-.x64.tar.gz': HTTP error 404

       response body:

       <html>
       <head><title>404 Not Found</title></head>
       <body>
       <center><h1>404 Not Found</h1></center>
       </body>
       </html>
```
