From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 17:10:26 +0000
Message-ID: <422311.r2987878371@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#pullrequestreview-2987878371
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, found a way to patch the scripts with the necessary executables. `makeWrapper` wasn't a good candidate for that task, it messed up with argv0, which the script relies on
