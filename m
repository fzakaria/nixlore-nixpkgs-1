From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Improve docs on how to verify keys
Date: Sat, 13 Jul 2024 11:39:06 +0000
Message-ID: <305237.rc1676812391@nixpkgs.nixlore.dev>
In-Reply-To: <305237.patch.e75d2c221086@nixpkgs.nixlore.dev>
References: <305237@nixpkgs.nixlore.dev> <305237.patch.e75d2c221086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305237#discussion_r1676812391
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -69,52 +69,73 @@ checks should be performed:
> [...]
> +    SomeMaintainer = {
> +      name = "Some Maintainer";
> +      email = "some.maintainer@example.com";
> +      github = "some-maintainer";
> +      githubId = 1234567890;
>        keys = [{
> -        fingerprint = "0000 0000 2A70 6423 0AED  3C11 F04F 7A19 AAA6 3AFE";
> +        fingerprint = "21E5 9F74 B993 9CAE 09E1  156A C894 8ADE 4250 5525";

Would be best to offer a suggestion that complies with `nixfmt`.

For a single item would be:
> keys = [ { fingerprint = "E10B D192 9231 08C7 3C35 7EC3 83E0 3DC6 F383 4086"; } ];
