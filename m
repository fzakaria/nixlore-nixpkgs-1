From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: add section on getting your PR merged
Date: Sun, 29 Sep 2024 21:10:53 +0000
Message-ID: <345033.rc1780171904@nixpkgs.nixlore.dev>
In-Reply-To: <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
References: <345033@nixpkgs.nixlore.dev> <345033.patch.22db2dc95358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345033#discussion_r1780171904
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -651,3 +651,79 @@ Names of files and directories should be in lowercase, with dashes between words
> [...]
> +- Provide smoke tests that the committer can run without much research or setup.
> +  Committers usually don't have the time or interest to learn how your component works and how they could test its functionality. If you can provide a quick guide on how to use the component in a meaningful way or a ready-made command that demonstrates that the package works as expected, the committer can easily convince themselves that your change is good.
> +  If it's automate-able, you could even turn this smoke test into an automated NixOS test which reviewers could simply run via Nix.
> +- Invite other users of the component to try it out and report their findings.
> +  If a committer sees the testimonials of other users trying your change and it works as expected for them, that too can convince the committer of your PR's quality.
> +- Describe what you have done to test your PR.
> +  If you can convince the committer that you have done sufficient quality assurance on your changes and they trust your report, this too can convince them of your PR's quality, albeit not as strongly as the methods above.
> +- Be a maintainer of the component.

```suggestion
- Become a maintainer of the component.
```
