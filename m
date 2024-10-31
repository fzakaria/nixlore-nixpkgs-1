From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lib/licenses:_mark_`watcom`_as_non=E2=80=90Free?=
Date: Thu, 31 Oct 2024 14:00:22 +0000
Message-ID: <352608.rc1824528250@nixpkgs.nixlore.dev>
In-Reply-To: <352608.patch.f465662a11ba@nixpkgs.nixlore.dev>
References: <352608@nixpkgs.nixlore.dev> <352608.patch.f465662a11ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352608#discussion_r1824528250
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1290,6 +1290,8 @@ lib.mapAttrs mkLicense ({
>    watcom = {
>      spdxId = "Watcom-1.0";
>      fullName = "Sybase Open Watcom Public License 1.0";
> +    free = false;

Would be good to add an annotation here (as it's not obvious)
