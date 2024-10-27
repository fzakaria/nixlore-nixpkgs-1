From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/README: add guidelines for committers
Date: Sun, 27 Oct 2024 20:44:32 +0000
Message-ID: <351744.rc1818179113@nixpkgs.nixlore.dev>
In-Reply-To: <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
References: <351744@nixpkgs.nixlore.dev> <351744.patch.77c379fc15b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351744#discussion_r1818179113
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -172,3 +172,34 @@ to the team without an approval by at least one existing member.
> [...]
> +is to avoid large-scale breakages shortly before or during a Zero Hydra
> +Failures (ZHF) campaign. These restrictions also intend to decrease the
> +likelihood of a delayed NixOS release.
> +
> +These are some example changes and if they are considered a breaking change
> +during a freeze period:
> +
> +- `foo: 1.2.3 -> 1.2.4` - Assuming this package follows semantic versioning and

What about adding another example about bumping leaf packages with breaking changes.  I used to think they are restricted during the freeze period.  However, according to the intention of the freeze period mentioned above, they presumably are allowed.

---

After some discussion, they are indeed restricted to not increase the risk of release process.
