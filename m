From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sat, 14 Sep 2024 11:44:03 +0000
Message-ID: <340663.rc1759722787@nixpkgs.nixlore.dev>
In-Reply-To: <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.patch.92b63881fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1759722787
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> +#!/usr/bin/env bb

```suggestion
#!/usr/bin/env nix-shell
#!nix-shell -p babashka curl jq -i bb
```
