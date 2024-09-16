From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 22:24:33 +0000
Message-ID: <342072.rc1762034029@nixpkgs.nixlore.dev>
In-Reply-To: <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev> <342072.patch.09eb3c64e802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#discussion_r1762034029
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fetchers.nix b/lib/fetchers.nix
> @@ -14,4 +19,157 @@
> [...]
> +
> +    hashTypes
> +    : the set of attribute names accepted as hash inputs, in addition to `hash`
> +
> +    required
> +    : whether to throw if no hash was present in the input; otherwise returns the original input, unmodified
> +  */
> +  normalizeHashes = {

Thinking about it, this should likely be singular
```suggestion
  normalizeHash = {
```

What do you think?
