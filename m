From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Thu, 06 Mar 2025 18:21:52 +0000
Message-ID: <380731.rc1983853921@nixpkgs.nixlore.dev>
In-Reply-To: <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.patch.f5d45f349977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1983853921
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,107 @@
> [...]
> +}:
> +let
> +  cfg = config.services.beszel-agent;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ BonusPlay ];
> +
> +  options.services.beszel-agent = {

More of a question than a review: Would it be better to have options under `services.beszel.agent` instead of `services.beszel-agent`, and the same for the hub?
