From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.72.1 -> 0.72.3
Date: Wed, 21 Aug 2024 09:46:56 +0000
Message-ID: <332818.c2301627137@nixpkgs.nixlore.dev>
In-Reply-To: <332818@nixpkgs.nixlore.dev>
References: <332818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332818#issuecomment-2301627137
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dnsproxy 0.73.0](https://github.com/AdguardTeam/dnsproxy/releases/tag/v0.73.0) was released yesterday, but it requires Go 1.22.6 that is still in staging (#332852), so I'd say this can be merged for now and updated once that Go version lands on master.
