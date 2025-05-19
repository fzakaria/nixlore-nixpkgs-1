From: "krad246" <krad246@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Mon, 19 May 2025 14:00:41 +0000
Message-ID: <402079.c2891150873@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2891150873
X-GitHub-Login: krad246
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could definitely see how that could be the case, but I do recall hitting this when building only this derivation as well, i.e. no other load on the system. I have generally been assuming it to be a computer load related issue but it'd be nice to get past having to manually compile this artifact in the first place. Do you think I should just move to 25.05?
