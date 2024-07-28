From: "mf81234" <mf81234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek-grub-theme: unstable-2022-06-04 -> unstable-2024-06-16
Date: Sun, 28 Jul 2024 18:31:55 +0000
Message-ID: <330654.c2254605197@nixpkgs.nixlore.dev>
In-Reply-To: <330654@nixpkgs.nixlore.dev>
References: <330654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330654#issuecomment-2254605197
X-GitHub-Login: mf81234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for all the mess with my force pushed commits, trying to keep the commit to be merged in one. Changes below:

- Due to known fetchpatch/fetchpatch2 issues with renaming/moving files (https://github.com/NixOS/nixpkgs/issues/266556), I implemented https://github.com/sandesh236/sleek--themes/pull/25 in the prePatch with a simple `mv`.
 - Applied https://github.com/sandesh236/sleek--themes/pull/22 with fetchpatch2
 - Changed version to match date of last patch https://github.com/sandesh236/sleek--themes/pull/25/commits/ac3eca3ed91bac9233948e7ea5dea295a79694a1
