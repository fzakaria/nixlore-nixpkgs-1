From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: Fix build failure
Date: Thu, 09 Jan 2025 17:33:07 +0000
Message-ID: <372437.c2580889059@nixpkgs.nixlore.dev>
In-Reply-To: <372437@nixpkgs.nixlore.dev>
References: <372437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372437#issuecomment-2580889059
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails in Python >= 3.12 because it depends on disutils. But it fixes the 3.11 target with this build.
