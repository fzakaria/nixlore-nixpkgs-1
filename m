From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop-gtk-theme: fix cross-compilation
Date: Tue, 08 Jul 2025 18:20:02 +0000
Message-ID: <423455.r2998680544@nixpkgs.nixlore.dev>
In-Reply-To: <423455@nixpkgs.nixlore.dev>
References: <423455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423455#pullrequestreview-2998680544
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Use optipng and inkscape from buildPackages, not from target

note that nixpkgs uses "target" in a different (and misleading) sense here; "host" would be the correct concept. <https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/cross-compilation.chapter.md#platform-parameters-ssec-cross-platform-parameters> (and the rest of the doc) might be useful if you plan to do a lot of cross compiling.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
