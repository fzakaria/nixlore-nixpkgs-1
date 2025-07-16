From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/REVIEWING: Init nixpkgs review checklist
Date: Wed, 16 Jul 2025 16:46:39 +0000
Message-ID: <425491.rc2210954141@nixpkgs.nixlore.dev>
In-Reply-To: <425491.patch.42616b305966@nixpkgs.nixlore.dev>
References: <425491@nixpkgs.nixlore.dev> <425491.patch.42616b305966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425491#discussion_r2210954141
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/REVIEWING.md b/pkgs/REVIEWING.md
> @@ -0,0 +1,7 @@
> +# Nixpkgs Review Checklist
> +
> +This is a list of things to look out for when reviewing PRs. A PR satisfying all of these points doesn't mean it's suitable to be merged, nor does failing a point mean it's unsuitable, rather this is meant to help centralize the list that every nixpkgs reviewer eventually starts to make. More important entries should be towards the top, even if they are only relevant to very few PRs (use your best judgment). This is not to duplicate the various contributing guidelines, although items such as "If the PR touches files in `pkgs/development/python-modules`, review `doc/languages-frameworks/python.section.md`" are useful, as these files change over time and reminders to review them are useful.
> +
> + * Even if ofborg shows the PR as evaluating correctly, it's possible that other changes to nixpkgs have since made it cause evaluation errors. If the PR is over one month old and it touches non-package files, suggest rebasing it on top of the latest `master`, `staging`, or `staging-next`, as applicable.
> + * If the PR touches files in `pkgs/development/python-modules`, review `doc/languages-frameworks/python.section.md`
> + * If the PR touches files in `pkgs/applications/editors/vscode/extensions`, review `pkgs/applications/editors/vscode/extensions/README.md`

These two points read more like an extension of this part:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#overview

Edit: And the "rule" here.. "if the PR touches..." smells like an automation opportunity for me. I'm just not sure about the feedback channel for it.
