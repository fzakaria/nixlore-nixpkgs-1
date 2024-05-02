From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [wofi-emoji] `line 5: wtype: command not found`
Date: Thu, 02 May 2024 01:46:40 +0000
Message-ID: <308357.c2089393042@nixpkgs.nixlore.dev>
In-Reply-To: <308357@nixpkgs.nixlore.dev>
References: <308357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308357#issuecomment-2089393042
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The fix](https://github.com/NixOS/nixpkgs/blob/58a1abdbae3217ca6b702f03d3b35125d88a2994/pkgs/applications/misc/wofi-emoji/default.nix#L19) is already in unstable channel. So I could not reproduce, the version there is still pretty out of date though, I will make a PR to update this, and then backport the changes to stable once that's done.
