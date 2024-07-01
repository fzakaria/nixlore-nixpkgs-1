From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Filius - Computer Network Simulator.
Date: Mon, 01 Jul 2024 18:53:07 +0000
Message-ID: <318005.rc1661427469@nixpkgs.nixlore.dev>
In-Reply-To: <318005@nixpkgs.nixlore.dev>
References: <318005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318005#discussion_r1661427469
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      simulate the exchange of messages in them and thus explore their structure
> +      and functionality experimentally. The target group are learners at secondary
> +      level in general education schools. Filius enables learning activities that
> +      are designed to support discovery-based learning in particular.";
> +    '';
> +    license = with lib.licenses; [
> +      gpl2
> +      gpl3

> Filius is provided under the terms of GPLv2 or GPLv3.
> -- <https://gitlab.com/filius1/filius/-/blob/master/Readme.md?ref_type=heads>

not sure but it feels like we should use gpl2Only and gpl3Only. The gpl license specifies that any later gpl version can also be used unless specified otherwise afaik but in this case it is specified
