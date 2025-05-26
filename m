From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-top-level-workspace: init at 0-unstable-2024-11-22
Date: Mon, 26 May 2025 14:46:19 +0000
Message-ID: <411127.c2909988051@nixpkgs.nixlore.dev>
In-Reply-To: <411127@nixpkgs.nixlore.dev>
References: <411127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411127#issuecomment-2909988051
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please take a look at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?
that's from the [Readme](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md):
"
Commit conventions

Make sure you read about the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) common to Nixpkgs as a whole.

Format the commit messages in the following way:

(pkg-name): (from -> to | init at version | refactor | etc)

(Motivation for change. Link to release notes. Additional information.)

    Examples:

        nginx: init at 2.0.1

        firefox: 54.0.1 -> 55.0

        https://www.mozilla.org/en-US/firefox/55.0/releasenotes/

(using "→" instead of "->" is also accepted)
"
Exactly this point is not clear to me. This package has no tag and therefore by definition no version. Nevertheless, it is buildable. How should I deal with this?
