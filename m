From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Tue, 14 May 2024 12:20:53 +0000
Message-ID: <311368.c2110062332@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2110062332
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It gives 404 to me without the `/obj/`

Oops! Try `curl -sf "https://www.feishu.cn/api/package_info?platform=12" | jq -r '.data.download_link' | sed 's/lf[0-9]*-ug-sign.feishucdn.com/sf3-cn.feishucdn.com\/obj/;s/?.*$//'` instead :sweat_smile: 
Yes, sed is very hard to read but it's a lot simpler than doing it in jq
