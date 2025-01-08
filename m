From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove with lib from meta
Date: Wed, 08 Jan 2025 18:33:26 +0000
Message-ID: <371862.c2578356554@nixpkgs.nixlore.dev>
In-Reply-To: <371862@nixpkgs.nixlore.dev>
References: <371862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371862#issuecomment-2578356554
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about using `with lib.maintainers;` for the meta.maintainers list?
