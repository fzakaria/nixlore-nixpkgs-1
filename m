From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldproxy: init at 0.31.4
Date: Sat, 06 Apr 2024 20:19:28 +0000
Message-ID: <301890.c2041184597@nixpkgs.nixlore.dev>
In-Reply-To: <301890@nixpkgs.nixlore.dev>
References: <301890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301890#issuecomment-2041184597
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that CI reports the build to fail to fetch the `src`. It seems the `version` is wrong. https://github.com/esp-rs/embuild/releases/tag/ldproxy-v0.3.2
