From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] earlyoom: use upstream systemd service and add proper test
Date: Tue, 31 Dec 2024 23:36:00 +0000
Message-ID: <331580.rc1900292908@nixpkgs.nixlore.dev>
In-Reply-To: <331580.rc1900117641@nixpkgs.nixlore.dev>
References: <331580@nixpkgs.nixlore.dev> <331580.rc1900117641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331580#discussion_r1900292908
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -433,6 +433,11 @@
>    be converted to UTF-8 unless the `useUtf8` package option is enabled; UTF-8
>    converted dictionaries will have the .utf8 suffix appended to its filename.
>  
> +- The `earlyoom` service is now using upstream systemd service, which enables

Rebased and moved it to 25.05 release note.
