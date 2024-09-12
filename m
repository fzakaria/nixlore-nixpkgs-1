From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-ui: init at 0.6.2
Date: Thu, 12 Sep 2024 12:11:05 +0000
Message-ID: <340662.r2300073728@nixpkgs.nixlore.dev>
In-Reply-To: <340662@nixpkgs.nixlore.dev>
References: <340662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340662#pullrequestreview-2300073728
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could get it to report the correct version by passing
`main.appVersion=...'` and co ([upstream Dockerfile](https://github.com/ngoduykhanh/wireguard-ui/blob/2fdafd34ca6c8f7f1415a3a1d89498bb575a7171/Dockerfile#L56))
