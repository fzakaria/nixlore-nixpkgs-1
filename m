From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: pin golang
Date: Sun, 29 Oct 2023 09:38:49 +0000
Message-ID: <264136.r1702926053@nixpkgs.nixlore.dev>
In-Reply-To: <264136@nixpkgs.nixlore.dev>
References: <264136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264136#pullrequestreview-1702926053
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`nix-build -A talosctl` builds for me on nixpkgs master (7484c3dd1ad8c29f4ad3c120c3f356f8e60b45ff), and the commit right before this PR (e00ef8492703d682133f630815ba566e8f72010d) - so this doesn't seem to fix anything.
