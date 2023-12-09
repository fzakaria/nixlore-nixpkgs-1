From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: change sshKey options to disallow path-types
Date: Sat, 09 Dec 2023 02:55:56 +0000
Message-ID: <266284.c1848103735@nixpkgs.nixlore.dev>
In-Reply-To: <266284@nixpkgs.nixlore.dev>
References: <266284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266284#issuecomment-1848103735
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix merge conflict with #252747, and in light of the changes made there, I'm reverting to just `nullOr str`. The option description does say it's supposed to be a file, and I added "Path to the" there, just for clarity.
