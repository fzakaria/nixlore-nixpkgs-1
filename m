From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma/systemsettings: add some dependencies
Date: Sun, 17 Mar 2024 15:12:02 +0000
Message-ID: <296619.c2002504166@nixpkgs.nixlore.dev>
In-Reply-To: <296619@nixpkgs.nixlore.dev>
References: <296619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296619#issuecomment-2002504166
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemsettings changes look OK, the rest I'm less confident about - you'd have to add qtsvg to _every app_ that wants to render SVG icons, which is probably the wrong solution. We may want to somehow propagate that information from the theme instead, and add qtsvg to the global environment.
