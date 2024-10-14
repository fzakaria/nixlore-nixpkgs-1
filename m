From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjmap: init at 0.1.0-unstable-2023-11-13
Date: Mon, 14 Oct 2024 01:35:07 +0000
Message-ID: <346977.rc1798661358@nixpkgs.nixlore.dev>
In-Reply-To: <346977.rc1798660347@nixpkgs.nixlore.dev>
References: <346977@nixpkgs.nixlore.dev> <346977.rc1798660347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346977#discussion_r1798661358
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tagPrefix = "v.";
> +  };
> +
> +  meta = {
> +    description = "Sendmail‐compatible JMAP client";
> +    homepage = "https://git.sr.ht/~rockorager/mjmap";
> +    license = lib.licenses.mpl20;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

Yes, as is `license = lib.licenses.free;`. See https://github.com/NixOS/nixpkgs/pull/329470#discussion_r1688547936, https://github.com/NixOS/nixpkgs/pull/330741#discussion_r1694354297, and https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1726493378 for my thoughts on this. Hopefully, in the future, both `license` and `sourceProvenance` will be mandatory fields.
