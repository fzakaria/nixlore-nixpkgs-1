From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ungoogled-chromium for macOS
Date: Sun, 28 Jan 2024 14:25:09 +0000
Message-ID: <283884.c1913614524@nixpkgs.nixlore.dev>
In-Reply-To: <283884@nixpkgs.nixlore.dev>
References: <283884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283884#issuecomment-1913614524
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vanilla chromium (`pkgs.chromium`) does not support darwin either.
You might want to follow #247855 and #244152.

We (@networkException and I), as the currently only two `{ungoogled-,}chromium` maintainers left in nixpkgs, will not work on darwin support.

But I guess you could let those who work on adding `chromium-bin` for darwin in the issue/pr linked above know, that you are interested in an ungoogled variant as well.
