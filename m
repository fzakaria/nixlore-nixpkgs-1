From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] lomiri.lomiri-gallery-app: init at 3.0.2
Date: Thu, 22 Aug 2024 21:04:12 +0000
Message-ID: <336579.c2305633806@nixpkgs.nixlore.dev>
In-Reply-To: <336579@nixpkgs.nixlore.dev>
References: <336579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336579#issuecomment-2305633806
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build nixosTests.lomiri nixosTests.lomiri-camera-app

---

Explaining check failures:

> Warning: Difference between 60ac12a4f89e8488f4f60bd851a94369042a5658 and original 8ef8e7fd8abadc05e92f7869541e2a03bbeaa96d may warrant inspection:

Difference is due to `pkgs/desktops/lomiri/applications/lomiri-gallery-app/default.nix` being `nixfmt`'d on master.

> Warning: Difference between d86677556f87e20dc84f2f12647c242db808ae97 and original cb0faa488a8cb204203bee71b6d96d3c504826ff may warrant inspection:

Difference is due to `ubuntu_font_family` being removed/split into `ubuntu-classic` on master.
