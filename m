From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binance: remove
Date: Fri, 10 Nov 2023 12:41:25 +0000
Message-ID: <266507.c1805665962@nixpkgs.nixlore.dev>
In-Reply-To: <266507@nixpkgs.nixlore.dev>
References: <266507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266507#issuecomment-1805665962
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds 1.48.4 does not have any releases for Linux (on the release there are only dmgs and exes). Plus, since version 1.42, I was not able to get Binance to work with any version of Electron (from 13 onwards).

If someone can get it working with a new version, then this PR can be set as a version upgrade. But honestly, just marking it as insecure on the current version (or on 1.41.0, which works, but was released almost a year ago) does not make sense to me, I'd rather send to my NUR.
