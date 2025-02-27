From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .editorconfig: Format .bash files like .sh
Date: Thu, 27 Feb 2025 08:14:45 +0000
Message-ID: <354885.rc1973074968@nixpkgs.nixlore.dev>
In-Reply-To: <354885.rc1968828182@nixpkgs.nixlore.dev>
References: <354885@nixpkgs.nixlore.dev> <354885.rc1968828182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354885#discussion_r1973074968
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
> @@ -232,50 +232,50 @@ for target in "${targets[@]}"; do
> [...]
> +                [[ $? -ne 0 ]] && die "Failed to get the hash for '$p'"
> +                sri=$(nix-hash --to-sri "sha256:$sha256")
> +                [[ $? -ne 0 ]] && die "Failed to convert '$sha256' hash to an SRI form"
> +            fi
> +
> +            # individual file entries
> +            cat <<EOF
> +$attr = import <nix/fetchurl.nix> {

**@emilazy**: I appreciate your perspective and agree that reporting issues is valuable in open-source projects. My intention was **never** to discourage bug reporting, but rather to **understand why** there's hesitation in submitting a PR for a fix that has already been identified. Given the effort already spent discussing the issue, creating the PR might have been a **quicker** resolution.

As **@l0b0** pointed out, anyone can open a PR. I’m genuinely curious about what makes this feel like an unreasonable request. If there's something preventing contributors from submitting fixes, understanding that could help improve the process for everyone.

**@paparodeo**: Reporting issues is a great way to contribute, but making fixes when possible is even better. I fully agree that the responsibility to fix a regression isn’t necessarily on the person who reported it. However, open-source thrives on collaboration, and ideally, we should all be here for the technology and improving it, bit by bit. Small contributions, like opening a PR for a quick fix, help projects move forward more efficiently.

That said, I personally find it odd to post a diff and expect someone else to turn it into a PR. Open-source works best when we all take ownership of our contributions. If submitting a PR isn't an option, perhaps just describing the issue without providing a diff would be more appropriate. Otherwise, it feels like leaving work half-done and waiting for someone else to pick up the rest.

I'm also unsubscribing from the thread now, enough time spent on this.

Cheers.
