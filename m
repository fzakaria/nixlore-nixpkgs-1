From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: Add a "Module requests" issue template
Date: Sat, 09 Nov 2024 08:59:39 +0000
Message-ID: <342713.rc1835320871@nixpkgs.nixlore.dev>
In-Reply-To: <342713.rc1835319599@nixpkgs.nixlore.dev>
References: <342713@nixpkgs.nixlore.dev> <342713.rc1835319599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342713#discussion_r1835320871
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/module_request.md b/.github/ISSUE_TEMPLATE/module_request.md
> @@ -0,0 +1,27 @@
> [...]
> +about: For modules that you would like to see
> +title: 'Module request: MODULENAME'
> +labels: '9.needs: module (new)'
> +assignees: ''
> +
> +---
> +
> +## Description

This is true, although semantically a second-level heading would make more sense. I'll switch this to a third-level heading and submit a separate PR to change to second-level headings (at least it's not as bad as using bold for headings 🤮)

EDIT: FWIW missing documentation uses second-level headings.
