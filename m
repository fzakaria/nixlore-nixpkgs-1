From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-django-4.2.11
Date: Tue, 16 Apr 2024 05:22:25 +0000
Message-ID: <304339.c2058251118@nixpkgs.nixlore.dev>
In-Reply-To: <304339@nixpkgs.nixlore.dev>
References: <304339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304339#issuecomment-2058251118
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't mention explicitly, but the issue only exists in `master..staging-next` currently (PR #303527).  On Hydra e.g. https://hydra.nixos.org/build/256380688

These tests now regressed on *-linux, both pythons, django_4 only.
