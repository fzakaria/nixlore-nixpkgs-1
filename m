From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sat, 07 Dec 2024 16:36:44 +0000
Message-ID: <361571.rc1874530123@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r1874530123
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,54 @@
> +# Pi-hole {#module-services-networking-pihole-ftl}
> +
> +*Upstream documentation*: <https://docs.pi-hole.net/>
> +
> +[Pi-hole](https://pi-hole.net/) is a suite for creating and managing a local DNS

Please break lines on sentence boundaries. Arbitrary breaks make review suggestion diffs needlessly messy.
