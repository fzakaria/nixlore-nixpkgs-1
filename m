From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leancrypto: init at 1.9.1, gnutls: build with leancrypto for PQC
Date: Sat, 08 Mar 2025 12:46:04 +0000
Message-ID: <388091.rc1986071345@nixpkgs.nixlore.dev>
In-Reply-To: <388091.patch.d8e037bf9160@nixpkgs.nixlore.dev>
References: <388091@nixpkgs.nixlore.dev> <388091.patch.d8e037bf9160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388091#discussion_r1986071345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250308124604.6QcbXAVkJZLgd6g44T-BWXZMUsz-D2e7q9sWogIv-ig@z>

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -22149,6 +22149,11 @@
>      githubId = 7116239;
>      keys = [ { fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; } ];
>    };
> +  solomonv = {
> +    name = "Solomon Victorino";

Would be nice to have another man of contact
