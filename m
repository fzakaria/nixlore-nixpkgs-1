From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hanko: init at 0.5.2
Date: Tue, 17 Dec 2024 21:47:22 +0000
Message-ID: <366005.rc1889269146@nixpkgs.nixlore.dev>
In-Reply-To: <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev> <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005#discussion_r1889269146
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Keeps your Git allowed signers file up to date with signing keys configured on software development platforms like GitHub and GitLab";
> +    homepage = "https://github.com/SRv6d/hanko";
> +    changelog = "https://github.com/SRv6d/hanko/blob/main/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ SRv6d ];

The case used is wrong. It should be `[ srv6d ]` as written in the maintainers.nix file.
