From: "ilya-epifanov" <ilya-epifanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] betaflight-configurator: fixed app initialization and added multiple version support, added 10.9.0
Date: Sun, 09 Nov 2025 17:35:49 +0000
Message-ID: <310811.c3508555202@nixpkgs.nixlore.dev>
In-Reply-To: <310811@nixpkgs.nixlore.dev>
References: <310811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310811#issuecomment-3508555202
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@krabodyan I'm done trying to push this over the line. The amount of bikeshedding and red tape will give a German post office a run for its money. You can try though.
You'll need to convince nwjs folks here (@qubitnano @MikaelFangel) that https://github.com/NixOS/nixpkgs/pull/310809 is actually necessary because nwjs broke compatibility in 0.85. Also you'll need to convince other folks that multi-versioning is actually required for this package since older BF, INAV and similar firmware isn't supported by newer configurators (also applies to https://github.com/NixOS/nixpkgs/pull/320056 https://github.com/NixOS/nixpkgs/pull/320054 https://github.com/NixOS/nixpkgs/pull/320052).
If I see any progress, I might step in and help rebase all these PRs.
Right now I don't care
