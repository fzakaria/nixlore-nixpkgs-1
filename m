From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: automatically maintain PR approval labels via a GH action
Date: Thu, 02 Nov 2023 11:39:16 +0000
Message-ID: <264633.c1790565005@nixpkgs.nixlore.dev>
In-Reply-To: <264633@nixpkgs.nixlore.dev>
References: <264633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264633#issuecomment-1790565005
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/actions/workflows/label-approved.yml this seems to work on push but not on pull_request_review currently... I guess github doesn't provide github.event.number for those events like it does for pushes, obviously.

Investigating.
