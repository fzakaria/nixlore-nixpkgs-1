From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:25:36 +0000
Message-ID: <418507.rc2172283218@nixpkgs.nixlore.dev>
In-Reply-To: <418507@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172283218
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/hide-update-check-dialog.patch b/pkgs/by-name/ri/rimsort/hide-update-check-dialog.patch
> @@ -0,0 +1,20 @@
> [...]
> +-                text=self.tr("You are running from Python interpreter."),
> +-                information=self.tr("Skipping update check..."),
> +-            )
> ++            # dialogue.show_warning(
> ++            #     title=self.tr("Update skipped"),
> ++            #     text=self.tr("You are running from Python interpreter."),
> ++            #     information=self.tr("Skipping update check..."),
> ++            # )

```suggestion
```
