From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: add darwin building to package
Date: Thu, 01 May 2025 05:22:18 +0000
Message-ID: <400148.c2844129985@nixpkgs.nixlore.dev>
In-Reply-To: <400148@nixpkgs.nixlore.dev>
References: <400148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400148#issuecomment-2844129985
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to make a wrapper for the flag, that sounds normal; however, I feel like it's normal for the app to also want access to the keychain to store login cookie? Unfortunately, I'm not very familiar with Darwin packaging at all though, so I can't give too much insight.
