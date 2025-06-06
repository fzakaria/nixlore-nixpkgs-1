From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: replace tls cert/key options and allow removing settings from rendered main.cf
Date: Fri, 06 Jun 2025 12:45:58 +0000
Message-ID: <413427.rc2132132304@nixpkgs.nixlore.dev>
In-Reply-To: <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
References: <413427@nixpkgs.nixlore.dev> <413427.patch.3cb8d47c1ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413427#discussion_r2132132304
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -30,6 +30,9 @@
>  
>  - `renovate` was updated to v40. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/40.0.0) for breaking changes.
>  
> +- Various changes to the `postfix` module may require changes to your configuration:

[nit] It would make more sense to introduce this line in the second commit, because as of the first commit where it's currently introduced, none of the described changes would require changes to configurations.
