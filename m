From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: WeChat
Date: Fri, 08 Nov 2024 02:34:10 +0000
Message-ID: <354234.c2463637708@nixpkgs.nixlore.dev>
In-Reply-To: <354234@nixpkgs.nixlore.dev>
References: <354234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354234#issuecomment-2463637708
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aucub* However, I don't believe that's the case. The wechat-uos package in the master branch of nixpkgs was downloaded from [uniontech.com](https://uniontech.com/)* and was originally designed exclusively for UOS, requiring a UOS license to operate.

Actually, `4.0.0.21` does not require `libuosdevicea` and `license.tar.gz` anymore (Will still try to find them, but it will not break usability and will let you login even you do not had them). I just remove them in local build and `wechat-uos` works normally. ~~Will upstream changes in the next PR.~~ Edit: Done in https://github.com/NixOS/nixpkgs/pull/354378

> Looks like download links are not versioned in any way — doesn't sound stable enough for inclusion in Nixpkgs

I had reached officials for this problem, but had not received any response yet.

For me, `wechat-uos` still has benefit in updates, as I could check updates from uniontech APT repo and easy to fetch updates automatically. Will consider rebased to official distributions after this issue is addressed.
