From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: WebApp crashes whole app
Date: Sun, 21 Sep 2025 11:09:53 +0000
Message-ID: <424868.c3315924775@nixpkgs.nixlore.dev>
In-Reply-To: <424868@nixpkgs.nixlore.dev>
References: <424868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424868#issuecomment-3315924775
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with `WEBKIT_DISABLE_DMABUF_RENDERER=1`
It doesn't works with `GDK_GL=x11`
