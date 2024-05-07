From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.customtkinter: init at 5.2.2
Date: Tue, 07 May 2024 13:20:49 +0000
Message-ID: <306344.rc1592472464@nixpkgs.nixlore.dev>
In-Reply-To: <306344.rc1592442489@nixpkgs.nixlore.dev>
References: <306344@nixpkgs.nixlore.dev> <306344.rc1592442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306344#discussion_r1592472464
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "customtkinter" ];
> +
> +  meta = {
> +    description = "A modern and customizable python UI-library based on Tkinter";
> +    longDescription = ''
> +      CustomTkinter is a python UI-library based on Tkinter, which provides new, modern and fully customizable widgets. They are created and used like normal Tkinter widgets and can also be used in combination with normal Tkinter elements. The widgets and the window colors either adapt to the system appearance or the manually set mode ('light', 'dark'), and all CustomTkinter widgets and windows support HighDPI scaling (Windows, macOS). With CustomTkinter you'll get a consistent and modern look across all desktop platforms (Windows, macOS, Linux).

Done
