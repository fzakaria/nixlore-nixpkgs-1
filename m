From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Tue, 14 Oct 2025 12:29:40 +0000
Message-ID: <398456.rc2428982195@nixpkgs.nixlore.dev>
In-Reply-To: <398456.rc2072594676@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev> <398456.rc2072594676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#discussion_r2428982195
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1488,6 +1488,7 @@ let
>      optionName: replacementInstructions:
>      { options, ... }:
>      {
> +      key = "removedOptionModule#" + concatStringsSep "_" optionName;

Kindly pinging @roberth, as we’re hoping for your response so this PR can move forward 🙏
