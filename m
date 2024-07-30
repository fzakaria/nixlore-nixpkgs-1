From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System service packages should not depend on `systemd` on non-NixOS Linux platforms
Date: Tue, 30 Jul 2024 06:01:30 +0000
Message-ID: <330821.c2257529735@nixpkgs.nixlore.dev>
In-Reply-To: <330821@nixpkgs.nixlore.dev>
References: <330821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330821#issuecomment-2257529735
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also #98094/#99240.

In my experience, adding `systemd` is often necessary to get `libudev`. (Indeed `udev` is an alias for `systemdMinimal`.)
