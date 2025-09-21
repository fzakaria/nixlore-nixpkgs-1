From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legal-reference-extraction: init at 0-unstable-2021-01-19
Date: Sun, 21 Sep 2025 23:00:42 +0000
Message-ID: <377634.rc2366431043@nixpkgs.nixlore.dev>
In-Reply-To: <377634.rc2346499620@nixpkgs.nixlore.dev>
References: <377634@nixpkgs.nixlore.dev> <377634.rc2346499620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377634#discussion_r2366431043
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/legal-reference-extraction/default.nix b/pkgs/development/python-modules/legal-reference-extraction/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonImportsCheck = [ "refex.extractor" ];
> +
> +  meta = {
> +    description = "legal reference extraction";
> +    homepage = "https://github.com/openlegaldata/legal-reference-extraction";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gm6k ];

Looking at the history (https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+drop+gm6k+is%3Aclosed), it looks like the maintainer entry was removed as a part of some longer-running campaign (since 2023) against the maintainer, where varying (often wrong and/or misrepresenting) reasons were claimed by varying people with commit privileges in order to justify removal. No cases are visible where the maintainer would have actually been acting against maintainer responsibilities. So, this seems to be more of a personal or political issue that would mandate moderation.

In order to not deprive the community of contributions from enthusiastic maintainers, it seems to be reasonable to first resolve the aforementioned issue, so the package can be merged with proper maintainer information.
