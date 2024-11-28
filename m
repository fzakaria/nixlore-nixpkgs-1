From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Thu, 28 Nov 2024 21:56:59 +0000
Message-ID: <266880.rc1862714255@nixpkgs.nixlore.dev>
In-Reply-To: <266880.rc1855449043@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.rc1855449043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1862714255
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docuseal/Gemfile b/pkgs/by-name/do/docuseal/Gemfile
> @@ -0,0 +1,74 @@
> +# frozen_string_literal: true
> +
> +source 'https://rubygems.org'
> +
> +ruby '3.3.4'

i can confirm it failing... But sadly I do not know a good fix for it. just remove this line?
