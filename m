From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Sun, 01 Dec 2024 10:25:34 +0000
Message-ID: <302611.rc1864814544@nixpkgs.nixlore.dev>
In-Reply-To: <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev> <302611.patch.7cd9f4198c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#discussion_r1864814544
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srs/package.nix b/pkgs/by-name/sr/srs/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postInstall = ''
> +      makeWrapper $out/objs/srs $out/bin/srs
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ossrs/srs";
> +    description = "A simple, high efficiency and realtime video server, supports RTMP, WebRTC, HLS, HTTP-FLV, SRT, MPEG-DASH and GB28181";

```suggestion
    description = "Simple, high efficiency and realtime video server, supports RTMP, WebRTC, HLS, HTTP-FLV, SRT, MPEG-DASH and GB28181";
```
