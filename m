From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: separate into individual font packages, 3.2.1 -> 3.3.0
Date: Thu, 21 Nov 2024 15:53:34 +0000
Message-ID: <354543.rc1852401090@nixpkgs.nixlore.dev>
In-Reply-To: <354543.r2451912946@nixpkgs.nixlore.dev>
References: <354543@nixpkgs.nixlore.dev> <354543.r2451912946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354543#discussion_r1852401090
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerd-fonts/manifests/hashes.json b/pkgs/data/fonts/nerd-fonts/manifests/hashes.json
> @@ -0,0 +1,546 @@
> +[
> +  {
> +    "filename": "0xProto.tar.xz",
> +    "hash": "sha256-1yvdg/AqkHHUuwrNOKN/5oeke9KRieg47fhH7Tm4fhA="
> +  },

Do you think you can make this file much shorter, by making it like this:

```json
{
  "0xProto.tar.xz": "sha256-1yvdg/AqkHHUuwrNOKN/5oeke9KRieg47fhH7Tm4fhA=",
  "3270.tar.xz": "sha256-...",
}
```

And note that the zip files are not needed. Committing such large repetitive files to a large repository such as Nixpkgs has significant costs.
