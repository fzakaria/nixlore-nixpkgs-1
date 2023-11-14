From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-osd: init at unstable-2023-11-15
Date: Tue, 14 Nov 2023 22:55:32 +0000
Message-ID: <266323.r1730951611@nixpkgs.nixlore.dev>
In-Reply-To: <266323@nixpkgs.nixlore.dev>
References: <266323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266323#pullrequestreview-1730951611
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks good to me and it seems to build, but I needed the following change to get it to run correctly, since they currently hardcode the path of the polkit helper
