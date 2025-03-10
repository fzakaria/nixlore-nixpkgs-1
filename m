From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] petsc: make version and source overridable
Date: Mon, 10 Mar 2025 16:34:19 +0000
Message-ID: <388715.c2711180715@nixpkgs.nixlore.dev>
In-Reply-To: <388715@nixpkgs.nixlore.dev>
References: <388715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388715#issuecomment-2711180715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always combine override and overrideAttrs and https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/pf/pflotran/package.nix#L35-L41 is not ugly.

We had similar interfaces in kdePackages before and removed them again because usage with the FOD was error prone and sometimes even hid errors.
