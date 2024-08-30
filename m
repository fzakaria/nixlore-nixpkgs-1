From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] winbox4: init at 4.0beta9
Date: Fri, 30 Aug 2024 20:06:58 +0000
Message-ID: <338351.r2273422453@nixpkgs.nixlore.dev>
In-Reply-To: <338351@nixpkgs.nixlore.dev>
References: <338351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338351#pullrequestreview-2273422453
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Awesome, tested the initial (4.0beta1) version earlier today and it seems to work. Not sure about MikroTik's planned release cycle here but I think we don't need to wait for a non-beta version as long as the default `winbox` package still points to the Wine version.

In particular, forums mentioned that Safe Mode doesn't seem to be implemented yet, so I guess that's a feature we should wait for before upgrading the default package.

Reviewed-by: yrd <yrd@users.noreply.github.com>
