From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvheadend: 4.2.8 -> 4.3-unstable-2024-08-04
Date: Mon, 02 Sep 2024 14:40:11 +0000
Message-ID: <332259.c2324903186@nixpkgs.nixlore.dev>
In-Reply-To: <332259@nixpkgs.nixlore.dev>
References: <332259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332259#issuecomment-2324903186
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the upstream project seems active, but the 4.2 branch isn’t, and there’s no migration path to 4.3/4.4, so breaking existing setups was going to be basically unavoidable from what I was able to gather. We will accept a package and module for 4.3 and I will be happy to review it, but the package had no interested maintainers and nobody has done the work yet. The packaging of 4.3 in this PR should be basically ready to go, so if you wanted to maintain it you could make a PR adding it as a new package and check that the module still works with that version; feel free to ping me if you do so. Maybe you and @oneingan could co‐maintain it since it seems there’s hopefully sufficient interest in keeping it running on NixOS?
