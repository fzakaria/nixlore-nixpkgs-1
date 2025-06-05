From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 16:55:55 +0000
Message-ID: <400194.rc2129331154@nixpkgs.nixlore.dev>
In-Reply-To: <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.patch.4b153aad5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2129331154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,64 @@
> [...]
> +server, you will need to consent to the terms and conditions. Upon startup, an error
> +log entry with a URL to the consent page will be generated.
> +
> +## Synapse Antispam Module {#module-services-draupnir-matrix-synapse-antispam}
> +
> +Use the Mjolnir Antispam module, Draupnir made no changes here and as such was not packaged.
> +It may be possible that the Mjolir Antispam module does *not* work with Draupnir in the future,
> +nor is the one in the Draupnir repository maintained or tested.

```suggestion
```

Removed in https://github.com/the-draupnir-project/Draupnir/pull/866
