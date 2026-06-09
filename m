From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `woeusb-ng`: Missing dependency on `ntfs3g` and requirement for `boot.supportedFilesystems = [ "ntfs" ];`
Date: Tue, 09 Jun 2026 23:01:16 +0000
Message-ID: <308518.c4664871913@nixpkgs.nixlore.dev>
In-Reply-To: <308518@nixpkgs.nixlore.dev>
References: <308518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308518#issuecomment-4664871913
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

are you sure the kernel side is needed anyway? i successfully created a boot stick just with ntfs3g dependency and without adding filesystem-support to my system conf
