From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "librewolf: 136.0.4-1 -> 137.0-1"
Date: Thu, 03 Apr 2025 12:10:58 +0000
Message-ID: <395581.c2775588875@nixpkgs.nixlore.dev>
In-Reply-To: <395581@nixpkgs.nixlore.dev>
References: <395581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395581#issuecomment-2775588875
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we should base the updateScript off the version on the download page rather than the tag (since it seems upstream may tag without actually “releasing”)? Though not actually sure they didn’t post a release…

Upstream issue for reference: https://codeberg.org/librewolf/issues/issues/2400
