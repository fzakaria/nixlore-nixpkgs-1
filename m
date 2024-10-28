From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffq: init at 0.3.0
Date: Mon, 28 Oct 2024 01:12:39 +0000
Message-ID: <344512.r2397715931@nixpkgs.nixlore.dev>
In-Reply-To: <344512@nixpkgs.nixlore.dev>
References: <344512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344512#pullrequestreview-2397715931
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`python3Packages` is preferred to `python3.pkgs`.

Please add `pytestCheckHook`. If it fails, try switching the fetcher to `fetchFromGitHub`, as PyPi archives sometimes strip tests for some reason.
