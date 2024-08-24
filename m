From: "zincentimeter" <zincentimeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Sat, 24 Aug 2024 12:25:15 +0000
Message-ID: <336638.rc1729952006@nixpkgs.nixlore.dev>
In-Reply-To: <336638.rc1729933633@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.rc1729933633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1729952006
X-GitHub-Login: zincentimeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +stdenv.mkDerivation {
> +
> +  pname = "wemeet";
> +  version = "3.19.2.400";
> +
> +  src = fetchurl {
> +    url = "https://updatecdn.meeting.qq.com/cos/fb7464ffb18b94a06868265bed984007/TencentMeeting_0300000000_3.19.2.400_x86_64_default.publish.officialwebsite.deb";

added the url that direct users to the download link in the description in the comment.
