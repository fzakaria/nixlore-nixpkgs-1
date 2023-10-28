From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: rewrite stateVersion docs (again), clean up some stateVersion usages (again)
Date: Sat, 28 Oct 2023 20:52:08 +0000
Message-ID: <263744.rc1375320456@nixpkgs.nixlore.dev>
In-Reply-To: <263744.rc1375318177@nixpkgs.nixlore.dev>
References: <263744@nixpkgs.nixlore.dev> <263744.rc1375318177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263744#discussion_r1375320456
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -224,12 +224,23 @@ in
> [...]
> +        #
> +        # This value being lower than the current NixOS release does NOT mean your system is
> +        # out of date, out of support, or vulnerable.
> +        #
> +        # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
> +        # and migrated your data accordingly.
> +        #
> +        # For more information, see `man configuration.nix`.

If this were a book I would be very opposed to the one paragraph - one sentence policy. I think I would probably just pack the points 2 to 5 in one paragraph. That way we have three paragraphs "What is this, what to do, further reading". But that’s really just my intuition. You can leave it as is.
