From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Mon, 22 Jan 2024 22:16:05 +0000
Message-ID: <282448.rc1462485228@nixpkgs.nixlore.dev>
In-Reply-To: <282448.rc1461827537@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev> <282448.rc1461827537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#discussion_r1462485228
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrpp/default.nix b/pkgs/applications/radio/sdrpp/default.nix
> @@ -1,45 +1,57 @@
> [...]
> -  version = "1.0.4";
> +
> +  # SDR++ uses a rolling release model.
> +  # Choose a git hash from head and use the date from that commit as
> +  # version qualifier
> +  git_hash = "3e58d4ba31eb0e78e85afdd811d80a32249fce19";
> +  git_date = "20240121";
> +  version = "1.1.0-" + git_date;

Sounds good. Done.
