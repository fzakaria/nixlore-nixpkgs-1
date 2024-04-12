From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpoases: init at 3.2.1
Date: Fri, 12 Apr 2024 07:20:41 +0000
Message-ID: <298325.rc1562135739@nixpkgs.nixlore.dev>
In-Reply-To: <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
References: <298325@nixpkgs.nixlore.dev> <298325.patch.840f9efd770a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298325#discussion_r1562135739
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = "releases/${finalAttrs.version}";
> +    hash = "sha256-NWKwKYdXJD8lGorhTFWJmYeIhSCO00GHiYx+zHEJk0M=";
> +  };
> +
> +  patches = [
> +    # Allow building as shared library.
> +    # This was merged upstream, and can be removed on next version

Can you please add a link to upstream PR or commit ?
