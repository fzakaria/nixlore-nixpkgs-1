From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 01 Mar 2025 23:25:38 +0000
Message-ID: <367695.c2692466979@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2692466979
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was updated to v4 2 days ago. #383757
In combination with this PR it builds, haven't tested it.

Asked in infra matrix about composable_kernel build time. The big-parallel builders are only 24 core :sweat_smile: so it'd be over the 10 hour build limit. We could increase the timeout but it's better if we can avoid it.  
Trying a hack to split the build into multiple parts that @emilazy suggested.
