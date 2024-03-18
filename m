From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma/systemsettings: add some dependencies
Date: Mon, 18 Mar 2024 06:03:09 +0000
Message-ID: <296619.c2002993774@nixpkgs.nixlore.dev>
In-Reply-To: <296619@nixpkgs.nixlore.dev>
References: <296619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296619#issuecomment-2002993774
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at it more, these should not be in `systemsettings` after all, they should ideally be propagated somehow from whatever is actually providing those KCMs.
