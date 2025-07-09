From: "thevar1able" <thevar1able@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Wed, 09 Jul 2025 18:26:28 +0000
Message-ID: <423835.rc2195712218@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2195712218
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://clickhouse.com";
> +    description = "Column-oriented database management system";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [
> +      orivej
> +      mbalatsko

I'm unsure if @orivej or @mbalatsko are still interested, didn't see them in a while.
