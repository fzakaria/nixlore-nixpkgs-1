From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-unwrapped: 132.0.2 -> 133.0
Date: Tue, 26 Nov 2024 22:27:58 +0000
Message-ID: <359324.c2502059892@nixpkgs.nixlore.dev>
In-Reply-To: <359324@nixpkgs.nixlore.dev>
References: <359324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359324#issuecomment-2502059892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installCheckPhase triggers a trap on aarch64-darwin: https://gist.github.com/mweinelt/c0f3883a57647229009e36a7dd3e1f4f

cc @booxter
