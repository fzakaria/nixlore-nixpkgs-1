From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ps-remote-play: init at 8.0.0
Date: Sat, 09 Aug 2025 09:06:55 +0000
Message-ID: <408206.rc2264616088@nixpkgs.nixlore.dev>
In-Reply-To: <408206.patch.998d320b7ab2@nixpkgs.nixlore.dev>
References: <408206@nixpkgs.nixlore.dev> <408206.patch.998d320b7ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408206#discussion_r2264616088
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/ps-remote-play/package.nix b/pkgs/by-name/ps/ps-remote-play/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  versionCheckProgramArg = [
> +    "${placeholder "out"}/Applications/RemotePlay.app/Contents/Info.plist"
> +  ];
> +  doInstallCheck = true;
> +  meta = {
> +    homepage = "https://remoteplay.dl.playstation.net/remoteplay/lang/gb/";
> +    maintainers = with lib.maintainers; [ ohheyrj ];
> +    description = "PS Remote Play is a free app that lets you stream and play your PS5 or PS4 games on compatible devices like smartphones, tablets, PCs, and Macs, allowing you to game remotely over Wi-Fi or mobile data.";

```suggestion
    description = "Lets you stream and play your PS5 or PS4 games on compatible devices like smartphones, tablets, PCs, and Macs, allowing you to game remotely over Wi-Fi or mobile data";
```
see https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
