From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 16:29:35 +0000
Message-ID: <395113.rc2023196566@nixpkgs.nixlore.dev>
In-Reply-To: <395113.patch.78e899234534@nixpkgs.nixlore.dev>
References: <395113@nixpkgs.nixlore.dev> <395113.patch.78e899234534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113#discussion_r2023196566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -134,6 +144,18 @@ runCommand "compare"
> [...]
> +    if [ "$FILE_SIZE" -gt "$MAX_SIZE" ]; then
> +        echo "File exceeds 1024 KB. Truncating..." >&2
> +        truncate -s "$MAX_SIZE" "$out/step-summary.md"
> +    fi
> +
>      cp "$maintainersPath" "$out/maintainers.json"
> 
>      # TODO: Compare eval stats

Still todo?
