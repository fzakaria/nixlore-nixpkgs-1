From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.waste_collection_schedule: init at 1.44.0
Date: Wed, 13 Dec 2023 17:41:58 +0000
Message-ID: <273717.rc1425688234@nixpkgs.nixlore.dev>
In-Reply-To: <273717.patch.c0268a7b9aef@nixpkgs.nixlore.dev>
References: <273717@nixpkgs.nixlore.dev> <273717.patch.c0268a7b9aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273717#discussion_r1425688234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix b/pkgs/servers/home-assistant/custom-components/waste_collection_schedule/default.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  buildHomeAssistantComponent,

```suggestion
{ lib,
, buildHomeAssistantComponent
```
