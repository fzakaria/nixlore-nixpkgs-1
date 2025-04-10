From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Thu, 10 Apr 2025 19:57:25 +0000
Message-ID: <397791.c2795025005@nixpkgs.nixlore.dev>
In-Reply-To: <397791@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#issuecomment-2795025005
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch on the packages missing the `passthru.updateScript` and packages not using `libcosmicAppHook`! Great work! That said...
1. I would prefer if those `updateScript` and `libcosmicAppHook` changes were added in their own separate PRs.
2. I recommend you hold off on this a bit. I'm close to finishing #397209 and that will require you to rebase a bit. That will be painful and I don't want you to rebase constantly. :)

Other than that, I approve the actual changes but temporary disapproval for reasons stated above.
