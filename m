From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefilesync: 14.0 -> 14.2
Date: Fri, 28 Feb 2025 15:48:39 +0000
Message-ID: <384269.rc1975634170@nixpkgs.nixlore.dev>
In-Reply-To: <384269.patch.306968264396@nixpkgs.nixlore.dev>
References: <384269@nixpkgs.nixlore.dev> <384269.patch.306968264396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384269#discussion_r1975634170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch b/pkgs/by-name/fr/freefilesync/skip-missing-Animal.dat.patch
> @@ -0,0 +1,66 @@
> [...]
> +     //have animal + text match *final* dialog width
> +@@ -150,13 +150,13 @@ AboutDlg::AboutDlg(wxWindow* parent) : AboutDlgGenerated(parent)
> + #endif
> +
> +     {
> +-        const int imageWidth = (m_panelDonate->GetSize().GetWidth() - 5 - 5 - 5 /* grey border*/) / 2;
> +-        const int textWidth  =  m_panelDonate->GetSize().GetWidth() - 5 - 5 - 5 - imageWidth;
> ++        // const int imageWidth = (m_panelDonate->GetSize().GetWidth() - 5 - 5 - 5 /* grey border*/) / 2;

Please delete code to have a cleaner patch file
