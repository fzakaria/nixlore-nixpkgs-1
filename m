From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_nixos/doc:_Add_chapter_=E2=80=9Cnecessary_syste?= =?utf-8?q?m_state=E2=80=9D?=
Date: Tue, 12 Dec 2023 14:58:57 +0000
Message-ID: <273384.rc1424126849@nixpkgs.nixlore.dev>
In-Reply-To: <273384.patch.735481ef6b8b@nixpkgs.nixlore.dev>
References: <273384@nixpkgs.nixlore.dev> <273384.patch.735481ef6b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273384#discussion_r1424126849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/systemd-state.section.md b/nixos/doc/manual/administration/systemd-state.section.md
> @@ -0,0 +1,50 @@
> [...]
> +specification allows for *any* hex-encoded 128b value, systemd itself uses
> +[UUIDv4], *i.e.* random UUIDs, and it is thus preferable to do so as well, in
> +case some software assumes `machine-id(5)` to be a UUIDv4. Those can be
> +generated with `uuidgen -r | tr -d -` (`tr` being used to remove the dashes).
> +
> +Such a `machine-id(5)` can be set by writing it to `/etc/machine-id` or through
> +the kernel's command-line, though NixOS' systemd maintainers discourage the
> +latter approach.

Can you provide reference or reason why so that it can be verified if it is still valid in the future?
