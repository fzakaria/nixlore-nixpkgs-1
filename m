From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 23.12.0 -> 24.5.0
Date: Mon, 27 May 2024 23:35:40 +0000
Message-ID: <311466.c2134141369@nixpkgs.nixlore.dev>
In-Reply-To: <311466@nixpkgs.nixlore.dev>
References: <311466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311466#issuecomment-2134141369
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why you perform all these by-name and nixfmt migrations when doing so is not reccomended. It is a lot of review churn, and this will anyway be done in treewides where the revs are added to the `git blame` ignore list.
