From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Fri, 19 Jul 2024 16:04:50 +0000
Message-ID: <322593.c2239519556@nixpkgs.nixlore.dev>
In-Reply-To: <322593@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#issuecomment-2239519556
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To trigger the ofborg CI, you need to rename your commits like these (just an example):

`pythonPackages.os-client-config: init at 2.1.0` > `python312Packages.os-client-config: init at 2.1.0`

See https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building
