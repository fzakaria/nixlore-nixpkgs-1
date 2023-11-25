From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photofield: 0.11.0 -> 0.13.0
Date: Sat, 25 Nov 2023 09:59:35 +0000
Message-ID: <269433.r1748809667@nixpkgs.nixlore.dev>
In-Reply-To: <269433@nixpkgs.nixlore.dev>
References: <269433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269433#pullrequestreview-1748809667
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I will try to take a proper look at it later but this fixes the ui 404 issue (i think it is just a rename upstream).

```diff
-  tags = [ "embedstatic" ];
+  tags = [ "embedui" ];
```
