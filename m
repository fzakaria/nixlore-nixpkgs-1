From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Fri, 11 Jul 2025 14:48:58 +0000
Message-ID: <421104.rc2200924458@nixpkgs.nixlore.dev>
In-Reply-To: <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.patch.b036b4565f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2200924458
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -646,192 +640,200 @@ If you have any problems with formatting, please ping the [formatting team](http
> [...]
> -Don't be afraid of asking for advice if you're uncertain how to do that, others have likely fixed such issues dozens of times and can help you out.
> -Your PR is unlikely to be merged if it has a known issue and it is the purpose of CI to alert you aswell as reviewers to these issues.
> +First, ensure that the failure is actually related to your change.
> +Sometimes, the CI system simply has a hiccup or the check was broken by someone else before.
> +Read through the error message; it's usually quite easy to tell whether it is caused by changes to the component you touched.
> +If it is indeed caused by your change, try to fix it.
> +Don't be afraid of asking for advice if you're uncertain how to do that, others might have fixed such issues already and can help you out.
> +Your PR will not be merged when CI is still failing.

```suggestion
Your PR will not be merged while CI is still failing.
```
