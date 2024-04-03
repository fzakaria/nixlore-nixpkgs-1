From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: add qtgraphicaleffects
Date: Wed, 03 Apr 2024 16:35:02 +0000
Message-ID: <300959.c2035074931@nixpkgs.nixlore.dev>
In-Reply-To: <300959@nixpkgs.nixlore.dev>
References: <300959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300959#issuecomment-2035074931
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does __not__ fix the issue.

I tried Gnome and Qt (KDE)  and both still have the same issue described in #300937 

I don't get any Qt or QML warnings with this PR anymore, but the underlying issue is not resolved. No suspicious log entries were found on my end either..
