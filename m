From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: enable build of libatomic
Date: Thu, 17 Apr 2025 12:09:14 +0000
Message-ID: <398520.c2812663483@nixpkgs.nixlore.dev>
In-Reply-To: <398520@nixpkgs.nixlore.dev>
References: <398520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398520#issuecomment-2812663483
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, you're right... I'm so used to my changes causing mass rebuilds :_ I'll change that and also rewrite the cmake options a bit so that we don't pass them in case of older versions that don't have them
