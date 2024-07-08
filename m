From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix hash
Date: Mon, 08 Jul 2024 00:59:28 +0000
Message-ID: <325267.r2162006977@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267#pullrequestreview-2162006977
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changing review as this does not properly devendor OpenSSL for edk2.mkDerivation which is a requirement.
