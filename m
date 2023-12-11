From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Mon, 11 Dec 2023 12:10:05 +0000
Message-ID: <271751.c1849953207@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751#issuecomment-1849953207
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, user creation is handled in [exporters.nix](https://github.com/NixOS/nixpkgs/blob/7d6c3583aff6960574001271b0e26dce2d11447a/nixos/modules/services/monitoring/prometheus/exporters.nix#L216C87-L216C87), if DynamicUser is disabled in exporters/sabnzbd.nix. Independently from the DynamicUser setting, there are also sensible defaults defined for all exporters in exporters.nix, including the settings you mentioned. So I think it wouldn't make much of a difference in this case to disable DynamicUser.
