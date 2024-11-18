From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.autosub: init at 2021-06-29
Date: Mon, 18 Nov 2024 11:56:31 +0000
Message-ID: <356158.c2482833328@nixpkgs.nixlore.dev>
In-Reply-To: <356158@nixpkgs.nixlore.dev>
References: <356158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356158#issuecomment-2482833328
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently failing test is due to my entry from lib.maintainers missing

Depending on your progress with #354823, you could also cherry-pick the [maintainer add](https://github.com/NixOS/nixpkgs/pull/354823/commits/0f27402c0944d32327479401a3b0ad3aca68d248) commit onto here. It won't cause merge conflicts, and if you rebase either PR after the other is merged, the duplicate commit will silently disappear.
