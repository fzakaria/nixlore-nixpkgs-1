From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-openbangla-keyboard: fix runtime crash
Date: Tue, 26 Dec 2023 22:24:44 +0000
Message-ID: <276968.c1869800611@nixpkgs.nixlore.dev>
In-Reply-To: <276968@nixpkgs.nixlore.dev>
References: <276968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276968#issuecomment-1869800611
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Also thanks @asifakonjee.

I was just wondering if the `substituteInPlace` lines in the postPatch phase are still required.
