From: "Arne-Zillhardt" <Arne-Zillhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CalCLI: init at 0.0.6
Date: Tue, 27 May 2025 14:45:02 +0000
Message-ID: <411196.rc2109401704@nixpkgs.nixlore.dev>
In-Reply-To: <411196.rc2108578913@nixpkgs.nixlore.dev>
References: <411196@nixpkgs.nixlore.dev> <411196.rc2108578913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411196#discussion_r2109401704
X-GitHub-Login: Arne-Zillhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calcli/package.nix b/pkgs/by-name/ca/calcli/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  vendorHash = "sha256-knNmeM/i9ltdaxmLSsfQA/gK6Uwb4Of9r9cxXKkXP5Y=";
> +
> +  meta = {
> +    description = "An overengineered (because it's fun) cross-platform CLI calculator app with a rich set of features";
> +    homepage = "https://github.com/n0rdy/calcli";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "calcli";
> +    platforms = [ "x86_64-linux" ];

Oh, I didn't knew that. Didn't had the chance to build it on something else. Thanks and removed it
