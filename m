From: "tjmcwiz" <tjmcwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inSync produces bwrap: Can't chdir to /etc/nixos: No such file or directory
Date: Sat, 20 Jan 2024 16:58:26 +0000
Message-ID: <281798.c1902175040@nixpkgs.nixlore.dev>
In-Reply-To: <281798@nixpkgs.nixlore.dev>
References: <281798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281798#issuecomment-1902175040
X-GitHub-Login: tjmcwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional information: 
- If your default browser is Google - it will fail to work when doing the authentication step. It seems the Google package when doing this attempts to update google-chrome.desktop which is in the nixos store (which is immutable) . The Mozilla packages works fine and so if that is your default browser - it will work.
- Starting with insync start --no-daemon seems to get things working (syncing) currently as mentioned in other tickets. There is some sort of issue as reported in /etc/mtab #258359 with mtab and there is a fix for it. 
- And as reported in other tickets the icon is missing on the toolbar although you can still click the invisible icon.
