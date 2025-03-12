From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: jacekpoz -> poz, detail updates
Date: Wed, 12 Mar 2025 19:39:07 +0000
Message-ID: <388580.c2718915826@nixpkgs.nixlore.dev>
In-Reply-To: <388580@nixpkgs.nixlore.dev>
References: <388580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388580#issuecomment-2718915826
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Shawn8901 yes, having commits split will result in broken eval, but only in `libbass.meta.maintainers`, `libbass` and `libass.meta` evaluate.

I am happy going back to one commit, or keep as is. 

thoughts @NickCao @wegank ?
