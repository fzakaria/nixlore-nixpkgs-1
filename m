From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:53:36 +0000
Message-ID: <400194.rc2129319803@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129319803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,64 @@
> [...]
> +
> +## Draupnir Setup {#module-services-draupnir-setup}
> +
> +First create a new unencrypted Room which will be used as a management room for Draupnir.
> +In this room, Draupnir will log possible errors and debugging information.
> +You'll need to set this room ID or alias in [services.draupnir.settings.managementRoom](#opt-services.draupnir.settings.managementRoom).
> +
> +Next, create a new user for Draupnir on your homeserver, if not present already.

```suggestion
Next, create a new user for Draupnir on your homeserver, if one does not already exist.
```
