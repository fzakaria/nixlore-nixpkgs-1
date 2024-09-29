From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: add `fallbackThemes` option
Date: Sun, 29 Sep 2024 06:44:04 +0000
Message-ID: <345057.c2381132788@nixpkgs.nixlore.dev>
In-Reply-To: <345057@nixpkgs.nixlore.dev>
References: <345057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345057#issuecomment-2381132788
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Great. Do we just patch this?

As you could notice, it expects `cursors` subfolder to exist, i.e. it will work with a symlink to the actual cursor theme but not with a theme that just has `index.theme` file.
