From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.b64: fixed build
Date: Wed, 24 Apr 2024 22:09:22 +0000
Message-ID: <306214.r2021038240@nixpkgs.nixlore.dev>
In-Reply-To: <306214@nixpkgs.nixlore.dev>
References: <306214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306214#pullrequestreview-2021038240
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works. 
```r
64::alphabet() |> as.character()
# [1] "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"


```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
