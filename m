From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog rootPasswordSha2 never works, no login possible
Date: Sun, 25 Aug 2024 14:56:40 +0000
Message-ID: <336972.c2308884655@nixpkgs.nixlore.dev>
In-Reply-To: <336972@nixpkgs.nixlore.dev>
References: <336972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336972#issuecomment-2308884655
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
service.opensearch.settings."search.max_aggregation_rewrite_filters" = "0";
```

should do it
