From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Mon, 07 Apr 2025 07:51:01 +0000
Message-ID: <395778.r2745832342@nixpkgs.nixlore.dev>
In-Reply-To: <395778@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778#pullrequestreview-2745832342
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did CI enforce you to `nixfmt` the file? Even if so, could you please decouple it from the change from the changes that only format the code and don't change it's meaning? I still don't understand why did you bother sending this PR (and wasting time of both a reviewer and yourself).
