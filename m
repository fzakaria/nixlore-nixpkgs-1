From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: remove darwin and bsd
Date: Thu, 07 Nov 2024 15:17:17 +0000
Message-ID: <354229.rc1832862223@nixpkgs.nixlore.dev>
In-Reply-To: <354229.patch.e5d280c40ba5@nixpkgs.nixlore.dev>
References: <354229@nixpkgs.nixlore.dev> <354229.patch.e5d280c40ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354229#discussion_r1832862223
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -1,3 +1,4 @@
> +# NOTE: bas and darwin labels are handled by ofborg

```suggestion
# NOTE: bsd and darwin labels are handled by ofborg
```
ofborg also sets the "cross" label
https://github.com/NixOS/ofborg/blob/5a4e743f192fb151915fcbe8789922fa401ecf48/ofborg/src/tasks/eval/nixpkgs.rs#L30-L35
