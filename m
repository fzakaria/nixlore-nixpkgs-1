From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Fri, 04 Oct 2024 23:04:13 +0000
Message-ID: <336261.rc1788402246@nixpkgs.nixlore.dev>
In-Reply-To: <336261.rc1787069261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev> <336261.rc1787069261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#discussion_r1788402246
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -15,6 +15,8 @@
>  /.github/workflows @NixOS/Security @Mic92 @zowoq
>  /.github/workflows/check-nix-format.yml @infinisil
>  /.github/workflows/nixpkgs-vet.yml @infinisil @philiptaron
> +/.github/workflows/codeowners.yml @infinisil
> +/.github/OWNERS @infinisil
>  /ci @infinisil @philiptaron @NixOS/Security

I'd say one would implicitly be added to the other. I guess expressing it like
```
/*
  Owners: @infinisil @cafkafk (approval-needed)
*/
```

would make this less confusing
