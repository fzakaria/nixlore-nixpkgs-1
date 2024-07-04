From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-by-name: link to githubstatus
Date: Thu, 04 Jul 2024 23:20:29 +0000
Message-ID: <323216.rc1666104390@nixpkgs.nixlore.dev>
In-Reply-To: <323216.patch.435f0daf1814@nixpkgs.nixlore.dev>
References: <323216@nixpkgs.nixlore.dev> <323216.patch.435f0daf1814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323216#discussion_r1666104390
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-by-name.yml b/.github/workflows/check-by-name.yml
> @@ -58,7 +58,7 @@ jobs:
>  
>              if [[ "$mergeable" == "null" ]]; then
>                if (( retryCount == 0 )); then
> -                echo "Not retrying anymore, probably GitHub is having internal issues"
> +                echo "Not retrying anymore, probably GitHub is having internal issues, check https://www.githubstatus.com/"

Comma splice.
```suggestion
                echo "Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com/"
```
