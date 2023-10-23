From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 4.0.5 -> 4.1.0
Date: Mon, 23 Oct 2023 13:45:35 +0000
Message-ID: <261174.c1775235985@nixpkgs.nixlore.dev>
In-Reply-To: <261174@nixpkgs.nixlore.dev>
References: <261174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261174#issuecomment-1775235985
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers could you look into this? Why is [this cmake file](https://github.com/weechat/weechat/blob/c156fee0e1f07d2854d8ccff182eda464a101a4b/cmake/FindGettext.cmake) not finding `libintl.h` on darwin, despite it being present at `${gettext}/include/libintl.h`?
