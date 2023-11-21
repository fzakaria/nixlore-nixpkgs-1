From: "diegobfernandez" <diegobfernandez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Add -H:PageSize=64K build option on aarch64
Date: Tue, 21 Nov 2023 08:49:35 +0000
Message-ID: <268774.c1820479810@nixpkgs.nixlore.dev>
In-Reply-To: <268774@nixpkgs.nixlore.dev>
References: <268774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268774#issuecomment-1820479810
X-GitHub-Login: diegobfernandez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply @thiagokokada. I updated the "Description of changes" to be more explicit on the reasons and effects of the change.
There should be no impact on non-Asahi. I also removed the mention to asahi as this issue applies to any non-4K kernels.

Also fixing the commits as requested.
