From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juce: enable extras (includes Projucer)
Date: Mon, 25 Mar 2024 23:56:47 +0000
Message-ID: <288898.rc1538380958@nixpkgs.nixlore.dev>
In-Reply-To: <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
References: <288898@nixpkgs.nixlore.dev> <288898.patch.41dd3cca21e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288898#discussion_r1538380958
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  meta = with lib; {
> +    description = "Cross-platform C++ application framework";
> +    longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
> +    homepage = "https://github.com/juce-framework/JUCE";
> +    license = with licenses; [ isc gpl3Plus ];
> +    maintainers = with maintainers; [ liarokapisv kashw2 ];
> +    platforms = platforms.all;
> +  };

It might be worth adding `mainProgram = Projucer` in here.
