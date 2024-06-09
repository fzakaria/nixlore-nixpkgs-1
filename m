From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 09 Jun 2024 16:35:55 +0000
Message-ID: <274052.rc1632349149@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1632345462@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1632345462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1632349149
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,80 @@
> +# Draupnir (Matrix Moderation Tool) {#module-services-draupnir}

People coming from mjolnir will probably have pantalaimon running. It would be good to notice when things break in obvious ways.
