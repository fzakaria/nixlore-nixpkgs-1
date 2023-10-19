From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium{Beta,Dev},google-chrome-{beta,dev}: drop
Date: Thu, 19 Oct 2023 01:01:02 +0000
Message-ID: <261870.c1769726996@nixpkgs.nixlore.dev>
In-Reply-To: <261870@nixpkgs.nixlore.dev>
References: <261870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261870#issuecomment-1769726996
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a maintainer, but I am also in favor of this. As these are not built by Hydra they are not useful for casual testing of newer versions and people who hack on Chromium or its packaging don't need them as they'll change the chromium derivation directly.
