From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow not filtering units
Date: Fri, 20 Oct 2023 13:35:31 +0000
Message-ID: <262292.rc1366986106@nixpkgs.nixlore.dev>
In-Reply-To: <262292.patch.a1012b216051@nixpkgs.nixlore.dev>
References: <262292@nixpkgs.nixlore.dev> <262292.patch.a1012b216051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262292#discussion_r1366986106
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md b/nixos/doc/manual/development/what-happens-during-a-system-switch.chapter.md
> @@ -44,6 +44,10 @@ of actions is always the same:
>  - Inspect what changed during these actions and print units that failed and
>    that were newly started
>  
> +By default, some units are filtered from the outputs to make it less spammy.
> +This can be disabled for development or testing by setting the environment variable
> +`STC_NO_UNIT_FILTER=1`

The name might not be super clear. Took me a while to get what it does.

```suggestion
`STC_DISPLAY_ALL_UNITS=1`
```
