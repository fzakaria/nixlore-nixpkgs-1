From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 12:34:55 +0000
Message-ID: <289690.c2149730221@nixpkgs.nixlore.dev>
In-Reply-To: <289690@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#issuecomment-2149730221
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your detailed feedback, @oxij, much appreciated! I'll rework this PR accordingly…

Regarding a separate PR for the update to texinfo 7.1 please see #262276, which [fails the `pkgs/by-name` check](https://github.com/NixOS/nixpkgs/actions/runs/9384098593/job/25839165922?pr=262276) for new packages / package versions, hence the introduction of this PR to include the refactoring and the version update.

Do you know of a way how to introduce texinfo 7.1 and pass the `pkgs/by-name` check?
