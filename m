From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dogedns: init at 0.2.6
Date: Fri, 19 Apr 2024 10:37:43 +0000
Message-ID: <305139.c2066301971@nixpkgs.nixlore.dev>
In-Reply-To: <305139@nixpkgs.nixlore.dev>
References: <305139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305139#issuecomment-2066301971
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should dogdns be dropped in favor of this ? https://github.com/NixOS/nixpkgs/issues/141368

Yes but not suitable for using alias, because this project only gets 18 stars and dogdns gets 5.8k. We can add something like
```
dogdns = throw "dogdns is removed since upstream ceased development. Recommend doggo or dogedns instead"
```
