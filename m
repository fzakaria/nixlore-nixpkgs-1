From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Mon, 29 Apr 2024 11:20:54 +0000
Message-ID: <306048.c2082461867@nixpkgs.nixlore.dev>
In-Reply-To: <306048@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#issuecomment-2082461867
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not just a matter of pressing the merge button.

Ongoing maintenance, as well as proper testing of this (and future releases) is important, and so far neither me nor @emilylange got a chance to test it, there's no VM tests and no thoughts around a NixOS module.

Additionally, the initial PR author adding this package didn't react on the question on whether they also want to maintain it, nor update it to pass CI.

Yes, if you intend to maintain it too, and work on these bits, you might want to open a PR by yourself. I might find some time this week to do some testing on my side as well.
