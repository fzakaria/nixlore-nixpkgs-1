From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.3.8 -> 4.4.0
Date: Sat, 12 Jul 2025 13:36:37 +0000
Message-ID: <414502.c3065469051@nixpkgs.nixlore.dev>
In-Reply-To: <414502@nixpkgs.nixlore.dev>
References: <414502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414502#issuecomment-3065469051
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, I wonder wether one day we could have something like this:
> 
> ```nix
> {
>   services.mastodon.settings = {
>     SMTP_HOST = …;
>     DB_HOST = …;
>     …
>   };
> }
> ```
> 
> This would still enable us to document options and assert their values, but would enable new users to use [upstream documentation](https://docs.joinmastodon.org/admin/config/) to configure their Mastodon instance.

For the record, I opened a PR for this: https://github.com/NixOS/nixpkgs/pull/424594
