From: "mgdelacroix" <mgdelacroix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mattermost: 8.1.4 -> 8.1.7
Date: Fri, 24 Nov 2023 23:01:38 +0000
Message-ID: <269691.rc1404668912@nixpkgs.nixlore.dev>
In-Reply-To: <269691.rc1404659717@nixpkgs.nixlore.dev>
References: <269691@nixpkgs.nixlore.dev> <269691.rc1404659717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269691#discussion_r1404668912
X-GitHub-Login: mgdelacroix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -8,33 +8,39 @@
> [...]
> +  tags = [ "production" ];
> +
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/mattermost/mattermost/server/public/model.Version=${version}"
>      "-X github.com/mattermost/mattermost/server/public/model.BuildNumber=${version}-nixpkgs"
> -    "-X github.com/mattermost/mattermost/server/public/model.BuildDate=1970-01-01"

Updated. I left the `BuildHashEnterprise=none` as the generated binary doesn't contain the enterprise part of the codebase
