From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: program.chromium.enable doesn't install chromium despite standard expectation
Date: Fri, 16 May 2025 11:30:07 +0000
Message-ID: <407595.c2886458466@nixpkgs.nixlore.dev>
In-Reply-To: <407595@nixpkgs.nixlore.dev>
References: <407595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407595#issuecomment-2886458466
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, the option seems to be in use at present for controlling whether chromium policies are used. The [options search](https://search.nixos.org/options?channel=unstable&show=programs.chromium.enable&from=0&size=50&sort=relevance&type=packages&query=programs.chromium.enable) says

    Whether to enable policies for chromium based browsers like Chromium, Google Chrome or Brave.

Shouldn't that be renamed to programs.chromium.policies first and current use deprecated???
