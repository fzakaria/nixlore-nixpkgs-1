From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rita: 4.8.0 -> 4.8.1
Date: Tue, 30 Jan 2024 23:58:23 +0000
Message-ID: <276207.c1918113289@nixpkgs.nixlore.dev>
In-Reply-To: <276207@nixpkgs.nixlore.dev>
References: <276207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276207#issuecomment-1918113289
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but in your case it opened that linked PR

I did that manually.

> I get the same error above but a related PR for backporting was not opened.

If there are only one or two PRs depended upon, you can do (add label) them in sequence manually. If many are involved, you are encouraged to cherry-pick all of them locally and open a combined PR.
