From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Fri, 15 Nov 2024 06:25:00 +0000
Message-ID: <356023.rc1843244741@nixpkgs.nixlore.dev>
In-Reply-To: <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.patch.fbbe972898fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1843244741
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -0,0 +1,53 @@
> +name: Eval
> +
> +on: pull_request_target

For this one I don't see why we actually need pull_request_target.
We can allow merges from users that modify the script here. 
It would also make the review of this pull request easier.

```suggestion
on: pull_request
```
