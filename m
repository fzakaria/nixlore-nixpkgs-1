From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyload-ng: drop js2py due to CVE-2024-28397
Date: Tue, 15 Oct 2024 23:12:20 +0000
Message-ID: <348917.c2415322994@nixpkgs.nixlore.dev>
In-Reply-To: <348917@nixpkgs.nixlore.dev>
References: <348917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348917#issuecomment-2415322994
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs `nixfmt` and `broken = pythonOlder "3.12";` and could perhaps use a backport to 24.05 (though that will break the package in the default package set there). Alternatively, we should probably just upgrade `js2py`to a non‐vulnerable version instead.
