From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: init at 25.0.3
Date: Mon, 22 Jan 2024 21:45:10 +0000
Message-ID: <278607.c1904874575@nixpkgs.nixlore.dev>
In-Reply-To: <278607@nixpkgs.nixlore.dev>
References: <278607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278607#issuecomment-1904874575
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @infinisil is the failing `pkgs/by-name` check due to the `inherit (callPackage` pattern a false positive or intended?

False positive, please ignore, master won't break from merging like this! Am working on a fix for this :)
