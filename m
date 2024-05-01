From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-notify-send: init at unstable-2020-02-24
Date: Wed, 01 May 2024 10:12:06 +0000
Message-ID: <288176.rc1586130735@nixpkgs.nixlore.dev>
In-Reply-To: <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
References: <288176@nixpkgs.nixlore.dev> <288176.patch.c64a3cae51c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288176#discussion_r1586130735
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "a2bab8b2fd8e8d14faa875b5cc3a73f1276cd88a";
> +    sha256 = "sha256-EwVkhyB87TJ3i9xJmmZMSTMUKvfbImI1S+y1vgRWbDk=";
> +  };
> +
> +  patches = [
> +    # show title of online videos instead of url
> +    (fetchpatch {
> +      url = "https://github.com/emilazy/mpv-notify-send/commit/948347e14890e15e89cd1e069beb1140e2d01dce.patch";

```suggestion
      url = "https://github.com/emilazy/mpv-notify-send/pull/6.patch";
```
would make the patch's origin clearer
