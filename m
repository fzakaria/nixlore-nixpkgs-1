From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/oauth2-proxy{,-nginx}:_renamed_from_oauth?= =?utf-8?q?2=5Fproxy,_also_renamed_the_servi=E2=80=A6?=
Date: Mon, 11 Dec 2023 14:07:42 +0000
Message-ID: <273233.rc1422516338@nixpkgs.nixlore.dev>
In-Reply-To: <273233.patch.34f87f3981ef@nixpkgs.nixlore.dev>
References: <273233@nixpkgs.nixlore.dev> <273233.patch.34f87f3981ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273233#discussion_r1422516338
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -32,6 +32,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `mkosi` was updated to v19. Parts of the user interface have changed. Consult the
>    [release notes](https://github.com/systemd/mkosi/releases/tag/v19) for a list of changes.
>  
> +- `services.oauth2_proxy` was renamed to `services.oauth2-proxy`. Also the corresponding service, user and group where renamed.

```suggestion
- `services.oauth2_proxy` was renamed to `services.oauth2-proxy`. Also the corresponding service, user and group were renamed.
```

typo
