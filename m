From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: 2.8.1 -> 2.8.3; iconConvtools: expand to unix platforms
Date: Thu, 16 Jan 2025 13:50:39 +0000
Message-ID: <365883.rc1918592074@nixpkgs.nixlore.dev>
In-Reply-To: <365883.rc1918519337@nixpkgs.nixlore.dev>
References: <365883@nixpkgs.nixlore.dev> <365883.rc1918519337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365883#discussion_r1918592074
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/update.sh b/pkgs/by-name/sk/skeditor/update.sh

I doubt that would help regardless. It's more than likely a misleading/buggy interface on GitHub's end when only the file mode is changed but there is otherwise no diff (which I think I have seen before with a less misleading message than "Empty file", but GitHub is pushing buggy UI updates all the time so it's not that surprising)

This should be reviewable as-is (at least as far as not needing to workaround GitHub's bugs in a way that's unlikely to help)
