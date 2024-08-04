From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openstack-config: remove hardcoded default password for the root account
Date: Sun, 04 Aug 2024 20:19:32 +0000
Message-ID: <328532.c2267657404@nixpkgs.nixlore.dev>
In-Reply-To: <328532@nixpkgs.nixlore.dev>
References: <328532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328532#issuecomment-2267657404
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* nixosTests.openstack-image-metadata: build successful :heavy_check_mark: 
* nixosTests.openstack-image-userdata: build failed with OOM ❌, but not related to this PR. Looks like the build is already failing on Hydra: https://hydra.nixos.org/build/268385875
