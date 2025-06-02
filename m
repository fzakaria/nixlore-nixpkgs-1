From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.oref_alert: 2.20.1 -> 2.21.1
Date: Mon, 02 Jun 2025 15:39:36 +0000
Message-ID: <413259.rc2121537366@nixpkgs.nixlore.dev>
In-Reply-To: <413259.patch.585af9cc6dee@nixpkgs.nixlore.dev>
References: <413259@nixpkgs.nixlore.dev> <413259.patch.585af9cc6dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413259#discussion_r2121537366
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix b/pkgs/servers/home-assistant/custom-components/oref_alert/package.nix
> @@ -11,13 +11,13 @@
> [...]
>      owner = "amitfin";
>      repo = "oref_alert";
>      tag = "v${version}";
> -    hash = "sha256-EsDGH7/newjHRYu4Lr5UkJ3qaaNupqlhe5CdffEpIVg=";
> +    hash = "sha256-ov/smP7rflRfQMqYduTxDAYj5xQkpZJSzIQZrP0YADQ=";
>    };
>  
>    dependencies = [

```suggestion
  dependencies = [
    aiofiles
```

Currently it leaks randomly in via `pytest-home-assistant-custom-component`, but that can change.
