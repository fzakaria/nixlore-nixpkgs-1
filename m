From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: feishu
Date: Tue, 14 May 2024 12:12:53 +0000
Message-ID: <311368.c2110045674@nixpkgs.nixlore.dev>
In-Reply-To: <311368@nixpkgs.nixlore.dev>
References: <311368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311368#issuecomment-2110045674
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work pretty well:
```console
$ curl -sf "https://www.feishu.cn/api/package_info?platform=12" | jq -r '.data.download_link' | sed 's/lf9-ug-sign/sf3-cn/;s/?.*$//'
https://sf3-cn.feishucdn.com/ee-appcenter/923be831/Feishu-linux_arm64-7.11.9.deb
```
