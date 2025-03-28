From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Fri, 28 Mar 2025 22:31:36 +0000
Message-ID: <391087.c2762731147@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2762731147
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering, is there any point to including the "fixed" ordering in the CI log:

![image](https://github.com/user-attachments/assets/0f33583c-8af1-40ff-8ce8-05b227da3d6b)

I think it would be enough to report the underlined path, and maybe the affected region. The gigantic "new_content" field below that is not really helping, at least for python-packages.nix. Maybe it helps on smaller files?
