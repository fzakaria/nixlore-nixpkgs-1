From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-initrd: add missing kmod-blacklist src
Date: Thu, 17 Oct 2024 19:46:21 +0000
Message-ID: <348505.c2420392811@nixpkgs.nixlore.dev>
In-Reply-To: <348505@nixpkgs.nixlore.dev>
References: <348505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348505#issuecomment-2420392811
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, confirmed that there is no difference between the resulting modprobe file with or without the perl oneliner. So this LGTM and frankly I wouldn't be terribly surprised if this inadvertently fixes some bugs; a number of those blacklist entries seem like good idea, though they may not be relevant in stage 1. Thanks!
