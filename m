From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeModulesClosure: handle firmware glob patterns
Date: Sun, 05 Nov 2023 12:12:43 +0000
Message-ID: <264052.r1713973691@nixpkgs.nixlore.dev>
In-Reply-To: <264052@nixpkgs.nixlore.dev>
References: <264052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264052#pullrequestreview-1713973691
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks sane to me from high-level perspective, but I'm not intimate with all the side effects that can emerge from doing it this way.

Ideally, we would have unit testing for this script…

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
