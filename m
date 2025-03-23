From: "rouzwelt" <rouzwelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple_sdk's setup hook breaks /usr/bin/git in devshells
Date: Sun, 23 Mar 2025 12:10:31 +0000
Message-ID: <355486.c2746176968@nixpkgs.nixlore.dev>
In-Reply-To: <355486@nixpkgs.nixlore.dev>
References: <355486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355486#issuecomment-2746176968
X-GitHub-Login: rouzwelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `/var/select/developer_dir` exist? If not, do `sudo xcode-select -s <path to>/Xcode.app`.

inside devshell?
I guess you dont mean inside devshell, but how that is gonna help? I have the same issue with gihtub macos runners for github workflows
