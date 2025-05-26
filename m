From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Mon, 26 May 2025 09:09:08 +0000
Message-ID: <409968.c2909024328@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#issuecomment-2909024328
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general: `rev = ` -> `tag = ` `sha256 = -> hash =` `repo = pname` is banned, see #277994; you should copy and paste pname in this case instead of referencing the variable.
> 
> Have you considered closing this PR in favour of opening one PR per package? Due to this being your first contribution(s), you're having to apply feedback given across multiple packages at once, which is slowing you / us down. It's also easier for prospective reviewers to submit their reviews (you'll likely need 2 reviewers)

Yes, I just opened one for [plink](https://github.com/NixOS/nixpkgs/pull/411057).
