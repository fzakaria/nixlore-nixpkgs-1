From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Fri, 29 Aug 2025 18:30:23 +0000
Message-ID: <419487.rc2310828184@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2310828184
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
> @@ -152,3 +152,18 @@ original files are by default stored in `/var/lib/nixos`.
> [...]
>  read-only. This means that unlike when using the Perl script, trying to add a
>  new user (e.g. via `useradd`) will fail right away.
> +
> +## Restrict usage time {#sec-restrict-usage-time}
> +
> +[Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/) is a screen
> +time managing application that helps optimizing time spent at computer for your
> +subordinates, children or even for yourself.

I won't block on this, as this file is already non-compliant and this addition is "in keeping" with the rest of the file. But FYI we try to follow [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) in documentation, especially markdown documentation.

```suggestion
[Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/) is a screen time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself.
```

The "one sentence per line" rule also serves to highlight where long sentences should be rephrased as shorter sentences:

```suggestion
[Timekpr-nExT](https://mjasnik.gitlab.io/timekpr-next/) is a screen time managing application.
It helps to optimize time spent at the computer for your subordinates, children or even for yourself.
```
