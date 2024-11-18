From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 19:41:27 +0000
Message-ID: <356803.c2483948620@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2483948620
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do. So I guess there is (finally) our difference. 
You could build the package (for now) without internet connection, or with an activated sandbox and make your rebuild succeed. In the future we should discuss ways to deactivate network tests completely for all platforms consistently for this package (and maybe others, too)
