From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [23.11] nextcloudPackages: update, nextcloud-notify_push: 0.6.7 -> 0.6.9
Date: Wed, 21 Feb 2024 11:29:10 +0000
Message-ID: <286339.c1956449520@nixpkgs.nixlore.dev>
In-Reply-To: <286339@nixpkgs.nixlore.dev>
References: <286339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286339#issuecomment-1956449520
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my setup
```
sudo -u nextcloud nextcloud-occ notify_push:self-test
✓ redis is configured
✓ push server is receiving redis messages
✓ push server can load mount info from database
✓ push server can connect to the Nextcloud server
✓ push server is a trusted proxy
✓ push server is running the same version as the app
```
