From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.32.2 -> 0.32.3
Date: Fri, 24 Nov 2023 07:21:10 +0000
Message-ID: <269325.c1825244010@nixpkgs.nixlore.dev>
In-Reply-To: <269325@nixpkgs.nixlore.dev>
References: <269325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269325#issuecomment-1825244010
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HKalbasi, I failed to notice the addition of this feature in the recent release, as it wasn't documented in the release notes. I believe enabling this feature could be useful. However, to address the concerns raised about its impact on the binary size in the upstream pull request, we might want to consider making it optional through a configurable parameter. For instance, using a parameter`withICUCalendar` that defaults to false could help manage this.
