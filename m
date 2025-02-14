From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Fri, 14 Feb 2025 14:06:17 +0000
Message-ID: <368598.c2659425482@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2659425482
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any ideas on how to move forward on this? would you feel more comfortable with this PR if I removed the changes from `generate-sources.py` and put the locations in a manually-managed json instead? Or split `generate-sources.py` into separate scripts for released and ea versions?

Or invest in making it easier to load out-of-tree JDKs instead?
