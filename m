From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Fri, 14 Mar 2025 17:28:22 +0000
Message-ID: <389737.c2725332484@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2725332484
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied a large chunk of code from *pkgs/servers/web-apps/lemmy/update.py*, thanks for the good work there! The new python script now covers the go modules hash too, and since it does that, I added it as an updateScript which should create automated PRs.

Also, yes, the python script is cleaner than the shell script by a large margin, I know.
