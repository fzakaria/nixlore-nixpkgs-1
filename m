From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n-m3u8dl-re: init at 0.3.0-beta
Date: Mon, 24 Feb 2025 07:21:52 +0000
Message-ID: <384692.rc1967129737@nixpkgs.nixlore.dev>
In-Reply-To: <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
References: <384692@nixpkgs.nixlore.dev> <384692.patch.16957e130a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384692#discussion_r1967129737
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n-/n-m3u8dl-re/reverse-arr.patch b/pkgs/by-name/n-/n-m3u8dl-re/reverse-arr.patch
> @@ -0,0 +1,42 @@
> [...]
> ++++ b/src/N_m3u8DL-RE/Util/OtherUtil.cs
> +@@ -70,7 +70,8 @@ internal static partial class OtherUtil
> +         var hours = -1;
> +         var mins = -1;
> +         var secs = -1;
> +-        arr.Reverse().Select(i => Convert.ToInt32(i)).ToList().ForEach(item =>
> ++        arr.Reverse();
> ++        arr.Select(i => Convert.ToInt32(i)).ToList().ForEach(item =>

same here, Reverse() is void
