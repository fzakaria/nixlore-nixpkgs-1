From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `woeusb-ng`: Missing dependency on `ntfs3g` and requirement for `boot.supportedFilesystems = [ "ntfs" ];`
Date: Wed, 10 Jun 2026 08:57:03 +0000
Message-ID: <308518.c4668362312@nixpkgs.nixlore.dev>
In-Reply-To: <308518@nixpkgs.nixlore.dev>
References: <308518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308518#issuecomment-4668362312
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my guess is that ntfs3g is able to format and mount the ntfs partition in userspace without requiring kernel module
