From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatsu: 0.3.0 -> 0.3.2
Date: Sat, 04 Jan 2025 14:16:00 +0000
Message-ID: <370567.rc1903106170@nixpkgs.nixlore.dev>
In-Reply-To: <370567.rc1903105888@nixpkgs.nixlore.dev>
References: <370567@nixpkgs.nixlore.dev> <370567.rc1903105888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370567#discussion_r1903106170
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
> @@ -1,26 +1,28 @@
>  {
>    fetchFromGitHub,

> Hmm... If only `nixfmt` did this automatically.

`nixfmt` is only a formatter, it doesn't enforce other rules. Input ordering is out of the scope of nixfmt.
