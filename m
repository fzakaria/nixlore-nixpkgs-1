From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrio-desktop: fix GPU issue by adding libGL to libPath
Date: Wed, 20 Dec 2023 17:16:16 +0000
Message-ID: <275689.c1864849540@nixpkgs.nixlore.dev>
In-Reply-To: <275689@nixpkgs.nixlore.dev>
References: <275689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275689#issuecomment-1864849540
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should add `libGL` to `libPath` instead.
