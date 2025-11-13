From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 15:13:36 +0000
Message-ID: <413335.rc2523852808@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.8833a572c2c2@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.8833a572c2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2523852808
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-probes/default.nix b/pkgs/development/python-modules/django-probes/default.nix

[Tests exist](https://github.com/painless-software/django-probes/tree/main/tests) for this module, so we should [enable them](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages).
