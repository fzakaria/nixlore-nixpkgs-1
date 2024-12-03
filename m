From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: Add the eval summary as a comment
Date: Tue, 03 Dec 2024 06:39:25 +0000
Message-ID: <361061.rc1867132050@nixpkgs.nixlore.dev>
In-Reply-To: <361061.patch.38003ce53b48@nixpkgs.nixlore.dev>
References: <361061@nixpkgs.nixlore.dev> <361061.patch.38003ce53b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361061#discussion_r1867132050
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -267,3 +267,21 @@ jobs:
>            GH_TOKEN: ${{ github.token }}
>            REPOSITORY: ${{ github.repository }}
>            NUMBER: ${{ github.event.number }}
> +
> +      - name: Adding comments

I am a bit surprised that these permissions are enough here:

```
permissions:
  pull-requests: write
```
