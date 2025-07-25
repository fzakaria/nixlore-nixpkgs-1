From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snappy: 1.2.1 -> 1.2.2 (take 2)
Date: Fri, 25 Jul 2025 19:45:15 +0000
Message-ID: <406663.rc2231891124@nixpkgs.nixlore.dev>
In-Reply-To: <406663.patch.5240499fb672@nixpkgs.nixlore.dev>
References: <406663@nixpkgs.nixlore.dev> <406663.patch.5240499fb672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406663#discussion_r2231891124
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
> @@ -3,30 +3,22 @@
> [...]
> +    hash = "sha256-bMZD8EI9dvDGupfos4hi/0ShBkrJlI5Np9FxE6FfrNE=";
>    };
>  
>    patches = [
> -    # Re-enable RTTI, without which other applications can't subclass
> -    # snappy::Source (this breaks Ceph, as one example)
> -    # https://tracker.ceph.com/issues/53060
> -    # https://build.opensuse.org/package/show/openSUSE:Factory/snappy

@trofi coming from

* https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3117744901

should this patch no longer be necessary?

I do not immediately understand the relation between the `revert-PUBLIC.patch` and the previous RTTI patch.
