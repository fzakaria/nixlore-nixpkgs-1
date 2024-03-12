From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.1.0-rc.16 backports
Date: Tue, 12 Mar 2024 15:16:20 +0000
Message-ID: <294824.rc1521658260@nixpkgs.nixlore.dev>
In-Reply-To: <294824.rc1519872543@nixpkgs.nixlore.dev>
References: <294824@nixpkgs.nixlore.dev> <294824.rc1519872543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294824#discussion_r1521658260
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/kanidm/default.nix b/pkgs/servers/kanidm/default.nix
> @@ -24,8 +24,8 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {

I don’t care that much about naming things. The way we did it previously (adding a comment that this is from a release branch) is fine with me.
We shouldn’t mark it as `unstable` if it’s from a release branch.
