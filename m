From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {licenses, check-meta}: add support for faircode licenses and specific license acceptance
Date: Mon, 06 Jan 2025 19:52:16 +0000
Message-ID: <370685.rc1904572856@nixpkgs.nixlore.dev>
In-Reply-To: <370685.rc1903346029@nixpkgs.nixlore.dev>
References: <370685@nixpkgs.nixlore.dev> <370685.rc1903346029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370685#discussion_r1904572856
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -2,25 +2,41 @@
> [...]
> +      # Most of our licenses are Free, explicitly declare unfree additions as such!
> +      free ? true,
> +      deprecated ? false,
> +      spdxId ? null,
> +      url ? null,
> +      fullName ? null,
> +      redistributable ? free,
> +      faircode ? false,

Well, that's frustrating. Individual freedoms it is then.
