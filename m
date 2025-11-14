From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Fri, 14 Nov 2025 09:36:44 +0000
Message-ID: <413335.rc2526720286@nixpkgs.nixlore.dev>
In-Reply-To: <413335.rc2526612691@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.rc2526612691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2526720286
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

This [still fails on Darwin](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19360065342/job/55389651225#step:9:53). Perhaps it's better to just skip them for now.
