From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 09 Nov 2025 13:55:43 +0000
Message-ID: <422550.c3508365065@nixpkgs.nixlore.dev>
In-Reply-To: <422550@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#issuecomment-3508365065
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BonusPlay Hi, thanks for the look. I can bump it here as well, as I have described in my previous comment, the current `1.2.14` is unusable, bumping it to `1.2.15` would solve the issue + missing `pyyaml` + and also missing `which` runtime dependency. :thinking: Should I do that?

 Though I still need someone to review the new changes in the NixOS module
