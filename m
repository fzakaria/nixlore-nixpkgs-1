From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rasdaemon: segmentation faults
Date: Mon, 11 Mar 2024 15:53:18 +0000
Message-ID: <295002.c1988774363@nixpkgs.nixlore.dev>
In-Reply-To: <295002@nixpkgs.nixlore.dev>
References: <295002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295002#issuecomment-1988774363
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the latest tagged version is broken on AMD because it doesn't include https://github.com/mchehab/rasdaemon/commit/f1ea76375281001cdf4a048c1a4a24d86c6fbe48
Now I'm running from the latest commit and it works fine
