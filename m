From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: sign darwin bundle executable
Date: Fri, 10 Nov 2023 04:02:11 +0000
Message-ID: <265529.c1805051913@nixpkgs.nixlore.dev>
In-Reply-To: <265529@nixpkgs.nixlore.dev>
References: <265529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265529#issuecomment-1805051913
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that this works and fixes the insta-close issue with the bundle on Sonoma.

Checked by switching home-manager's mpv.package input from my normal `github:nixos/nixpkgs/nixpkgs-unstable` to `github:davidstritzl/nixpkgs/mpv-bundle-darwin` and rebuilding. To run, I right-clicked a .mkv file and manually directed Open With to `~/Applications/Home Manager Apps/mpv.app`. On unstable, mpv closes immediately. From this branch, the video plays without issue.
