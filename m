From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Mon, 14 Oct 2024 22:44:47 +0000
Message-ID: <348390.rc1800203221@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1798651194@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1798651194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1800203221
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/deps.nix b/pkgs/by-name/dn/dnspy/deps.nix
> @@ -0,0 +1,85 @@
> [...]
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Language.Intellisense"; version = "15.5.27130"; hash = "sha256-B50voQegMnPUXV4MZKjsQ1svPo+uwYLugtD60qQnO00="; })
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Text.Data"; version = "15.5.27130"; hash = "sha256-p19pt6/oiOVcQUJ2vd7uav+ef4E/2L3s/XURCQ6sPNg="; })
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Text.Logic"; version = "15.5.27130"; hash = "sha256-O9KvdkpX1ikP5fZKfFGL+fcUFm1qPXv+ZtmmtwmDxaE="; })
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Text.UI"; version = "15.5.27130"; hash = "sha256-RNcSVzMflgsTSHBO2qrtymQdsQJ9/1KQ+Ze+qIVXyio="; })
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Text.UI.Wpf"; version = "15.5.27130"; hash = "sha256-WxeN3vcQu3mUiB/hTuB1Pm49bUx+FZQ3b4kGKfgdUQE="; })
> +  (fetchNuGet { pname = "Microsoft.VisualStudio.Validation"; version = "17.8.8"; hash = "sha256-sB8GLRiJHX3Py7qeBUnUANiDWhyPtISon6HQs+8wKms="; })
> +  (fetchNuGet { pname = "Microsoft.WindowsDesktop.App.Ref"; version = "8.0.8"; hash = "sha256-Gd3Y0mpvG9lADIr6o/E8Ab3Efml9RynKxVJCgBq+H9w="; })
> +  (fetchNuGet { pname = "Microsoft.WindowsDesktop.App.Runtime.win-x64"; version = "8.0.8"; hash = "sha256-N78uhT3zWQIpl7TmVIuwhG7IIt0ti8+DUFGMxogOT7k="; })

> it will need to be run alongside a full dotnet update

why do you say that? what you have looks good to me.
