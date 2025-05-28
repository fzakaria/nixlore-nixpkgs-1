From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.46.5 -> 0.49.2
Date: Wed, 28 May 2025 04:21:19 +0000
Message-ID: <411491.c2914861539@nixpkgs.nixlore.dev>
In-Reply-To: <411491@nixpkgs.nixlore.dev>
References: <411491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411491#issuecomment-2914861539
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anytype seems to have issues with synchronizing via AnySync on older versions (the sync button is glowing in a warning colour). So it seems that we should backport all releases from now on, to ensure there are no issues with the sync leading to potential data loss.
