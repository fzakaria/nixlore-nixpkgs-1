From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Thu, 18 Jan 2024 19:06:30 +0000
Message-ID: <281814.rc1457871441@nixpkgs.nixlore.dev>
In-Reply-To: <281814@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1457871441
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/bsync/default.nix b/pkgs/applications/networking/sync/bsync/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    chmod +x $out/bin/bsync
> +  '';
> + 
> +  meta = with lib; {
> +    homepage = "https://github.com/dooblem/bsync";
> +    description = "Bidirectional Synchronization using Rsync";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers;  [ "dietmarw" ];

You can rebase on master and fix this line so it references your new maintainers entry.
