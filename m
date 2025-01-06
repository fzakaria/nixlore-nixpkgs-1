From: "yechielw" <yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] smap: init at 0.1.12
Date: Mon, 06 Jan 2025 10:53:55 +0000
Message-ID: <371146.rc1904008478@nixpkgs.nixlore.dev>
In-Reply-To: <371146.rc1903984475@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev> <371146.rc1903984475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146#discussion_r1904008478
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7010,7 +7010,10 @@
>      github = "ethancedwards8";
>      githubId = 60861925;
>      name = "Ethan Carter Edwards";
> -    keys = [ { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; } ];
> +    keys = [
> +      { fingerprint = "0E69 0F46 3457 D812 3387  C978 F93D DAFA 26EF 2458"; }
> +      { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
> +    ];

I don't know how this happend.
I ran `git checkout upstream/master -- maintainers/maintainer-list.nix` to update my local branch with the latesets verison. @ethancedwards8 modified the file in the meantime which caused the change to be commited into my branch.
please refer to https://github.com/NixOS/nixpkgs/commit/c89d90c026587ffcdf3839595fe0f62fd3272adf
Let me know if i  did something wrong.
