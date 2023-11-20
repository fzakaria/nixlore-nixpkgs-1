From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Take advantage of section descriptions
Date: Mon, 20 Nov 2023 16:17:39 +0000
Message-ID: <268619.rc1399445076@nixpkgs.nixlore.dev>
In-Reply-To: <268619.patch.055ba65fed8e@nixpkgs.nixlore.dev>
References: <268619@nixpkgs.nixlore.dev> <268619.patch.055ba65fed8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268619#discussion_r1399445076
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -1,16 +1,17 @@
> [...]
> +  See [GVariant Format Strings](https://docs.gtk.org/glib/gvariant-format-strings.html) for details.
> +
> +  :::{.warning}
> +  This API is not considered fully stable and it might therefore
> +  change in backwards incompatible ways without prior notice.
> +  :::
> +*/
> +

@linsui This now gets rendered in the Nixpkgs manual. Note that I changed the "Note" to a "Warning" here, does that sound good?
