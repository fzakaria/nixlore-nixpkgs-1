From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtuber: init at 0-unstable-2024-10-11
Date: Tue, 22 Oct 2024 12:35:01 +0000
Message-ID: <350471.rc1810642423@nixpkgs.nixlore.dev>
In-Reply-To: <350471.patch.e4f41d5598f8@nixpkgs.nixlore.dev>
References: <350471@nixpkgs.nixlore.dev> <350471.patch.e4f41d5598f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350471#discussion_r1810642423
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtuber/package.nix b/pkgs/by-name/gt/gtuber/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    glib
> +    libsoup_3
> +    json-glib
> +    libxml2
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +  ];
> +

set `passthru.updateScript` to `unstableGitUpdater` if we want to stay on latest commit all the time.
