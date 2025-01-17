From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 17 Jan 2025 09:05:31 +0000
Message-ID: <274052.rc1919780877@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1919780877
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,86 @@
> +# Draupnir (Matrix Moderation Bot) {#module-services-draupnir}

You need to add an entry in redirects.json for each section with ID
- module-services-draupnir
- module-services-draupnir-setup
- module-services-draupnir-matrix-synapse-antispam
- module-services-draupnir-setup-ems
