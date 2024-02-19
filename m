From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: fix xdg-desktop-portal-cosmic path
Date: Mon, 19 Feb 2024 20:08:20 +0000
Message-ID: <290001.c1953099178@nixpkgs.nixlore.dev>
In-Reply-To: <290001@nixpkgs.nixlore.dev>
References: <290001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290001#issuecomment-1953099178
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nyabinary,

There were actually 2 separate issues.
Since we don't use just build we need to pass the variable directly.
