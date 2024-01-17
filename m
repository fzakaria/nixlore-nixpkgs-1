From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csharpier: init at 0.26.4
Date: Wed, 17 Jan 2024 19:51:41 +0000
Message-ID: <272806.rc1456398697@nixpkgs.nixlore.dev>
In-Reply-To: <272806.patch.8f18726e976b@nixpkgs.nixlore.dev>
References: <272806@nixpkgs.nixlore.dev> <272806.patch.8f18726e976b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272806#discussion_r1456398697
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cs/csharpier/package.nix b/pkgs/by-name/cs/csharpier/package.nix
> @@ -0,0 +1,19 @@
> +{ buildDotnetGlobalTool, lib }:
> +
> +buildDotnetGlobalTool {
> +  pname = "csharpier";
> +  version = "0.26.4";

[`0.27.0`](https://github.com/belav/csharpier/releases/tag/0.27.0) seems to have just released, if you'd like to bump before merge.
