From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Mon, 28 Oct 2024 15:03:01 +0000
Message-ID: <349470.rc1819234915@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816050440@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816050440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1819234915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor-bin/package.nix b/pkgs/by-name/ap/apkeditor-bin/package.nix

Yeah? Almost any software we are packaging in nixpkgs is not using the exact version of all dependencies as upstream does but usually that is not that big of a deal especially if it is just a patch or a minor release.

> one of them may have bugs that the other one does not have.

Is that theoretical or did the from source compiled version actually not work as expected in your tests?
