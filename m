From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdr-j-fm: init at 3.16-unstable-2023-12-07
Date: Mon, 03 Jun 2024 12:11:07 +0000
Message-ID: <316852.c2145035143@nixpkgs.nixlore.dev>
In-Reply-To: <316852@nixpkgs.nixlore.dev>
References: <316852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316852#issuecomment-2145035143
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that in this case not using `libsForQt5` is preferred, as it makes it possible to cross compile it. What do you think?

I am not super familiar with the cross compiling intricacies. I would tend to recommend `libsForQt5` since this is the standard way to package a Qt-GUI package (?).
