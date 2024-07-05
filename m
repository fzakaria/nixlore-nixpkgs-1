From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] prismlauncher: 8.3 -> 8.4; refactor
Date: Fri, 05 Jul 2024 19:48:16 +0000
Message-ID: <321851.c2211344548@nixpkgs.nixlore.dev>
In-Reply-To: <321851@nixpkgs.nixlore.dev>
References: <321851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321851#issuecomment-2211344548
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a minor update that contains new functionality and large bug fixes with no breaking changes

regarding the changes to the expression: the only thing that really breaks here would be some of the new assertions. i would honestly consider these bugs in the packaging itself though, as there's no reason to have many of them set on platforms besides linux and allowing them to be defined but be a no-op isn't a great experience. the defaults of these overrides also remain the same, keeping impact pretty minimal
