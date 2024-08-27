From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-open issue: hyperlinks in 3rd party applications not correctly loading in default browser
Date: Tue, 27 Aug 2024 11:35:04 +0000
Message-ID: <337686.c2312317037@nixpkgs.nixlore.dev>
In-Reply-To: <337686@nixpkgs.nixlore.dev>
References: <337686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337686#issuecomment-2312317037
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just solved it.

I was missing "%U" at the end of each "exec" string in the `xdg.desktop.entries`
