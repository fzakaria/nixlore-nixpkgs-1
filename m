From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Fri, 03 Jan 2025 20:41:11 +0000
Message-ID: <370711.c2569789518@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2569789518
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or, hmm, I guess 2.12 is for GTK 2? But still it seems like we’re on a release from 2014 when there are upstream commits from 2020? We should probably bump; maybe it’ll even fix the issue.

Edit: Actually it seems like https://github.com/GLibSharp/GtkSharp is the repo for GTK 3, and there’s a release from 2021 and commits from a year ago.
