From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 15:04:02 +0000
Message-ID: <273384.rc1424137858@nixpkgs.nixlore.dev>
In-Reply-To: <273384.patch.735481ef6b8b@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev> <273384.patch.735481ef6b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#discussion_r1424137858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
> @@ -0,0 +1,50 @@
> [...]
> +## `/var/log/journal/{machine-id}` {#sec-var-journal}
> +
> +Lastly, {manpage}`systemd-journald(8)` writes the system's journal in binary
> +form to `/var/log/journal/{machine-id}`; if (locally) persisting the entire log
> +is desired, it is recommended to make all of `/var/log/journal` persistent.
> +
> +If not, one can set `Storage=volatile` in {manpage}`journald.conf(5)`
> +(`services.journald.storage = "volatile";`), which disables journal persistence

Link will ensure the option exists:

```suggestion
([`services.journald.storage = "volatile";`](#opt-services.journald.storage)), which disables journal persistence
```
