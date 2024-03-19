From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 13:45:03 +0000
Message-ID: <290122.rc1530398952@nixpkgs.nixlore.dev>
In-Reply-To: <290122@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530398952
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/strlcpy.patch b/pkgs/applications/virtualization/virtualbox/guest-additions/strlcpy.patch
> @@ -0,0 +1,116 @@
> +# https://www.virtualbox.org//changeset/102989/vbox

I find these source references easier to find, if they are placed where the patch is referenced rather than inside the patch itself.

It would also be nice to fetch these using `fetchpatch`, but the vbox SVN UI doesn't seem to allow this. :hankey:
