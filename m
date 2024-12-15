From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imageio: remove useless disabled tests
Date: Sun, 15 Dec 2024 16:51:25 +0000
Message-ID: <365393.c2543946515@nixpkgs.nixlore.dev>
In-Reply-To: <365393@nixpkgs.nixlore.dev>
References: <365393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365393#issuecomment-2543946515
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate please? Why is that code useless?

Actually, the package builds fine without having to disabled those tests.
I think the the `pytestFlagsArray = [ "-m 'not needs_internet'" ];` is enough.
