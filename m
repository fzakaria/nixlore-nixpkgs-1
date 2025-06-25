From: "Yappaholic" <Yappaholic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: introduce `mirror://`
Date: Wed, 25 Jun 2025 21:03:58 +0000
Message-ID: <414807.c3006143155@nixpkgs.nixlore.dev>
In-Reply-To: <414807@nixpkgs.nixlore.dev>
References: <414807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414807#issuecomment-3006143155
X-GitHub-Login: Yappaholic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why this change is actually necessary. Did you have problems with downloading from downloads.jetbrains.com?

Some people report that downloading without a mirror can have issues (see [here](https://intellij-support.jetbrains.com/hc/en-us/articles/206544699-IDE-distribution-download-doesn-t-work-or-hangs-at-the-end)). Also, in sanctioned countries `https://download-cf.jetbrains.com` works, when `https://download.jetbrains.com` throws code 451 with message `We are sorry, but we are currently unable to provide our products or services to you due to export control regulations.`.
