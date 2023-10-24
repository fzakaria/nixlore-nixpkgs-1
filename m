From: "alexflurieagility" <alexflurieagility@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog: 7.45.1 -> 7.48.1
Date: Tue, 24 Oct 2023 19:10:38 +0000
Message-ID: <263160.r1695701289@nixpkgs.nixlore.dev>
In-Reply-To: <263160@nixpkgs.nixlore.dev>
References: <263160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263160#pullrequestreview-1695701289
X-GitHub-Login: alexflurieagility
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@aaronjheng thanks so much for the quick fix! This is using `buildGo121Module` under the hood, right? My only worry is that a change to point `buildGo122Module` that results in a runtime failure may miss the regression even with the test. Do you think this approach is best? I've seen some go modules override the builder in all-packages, but that feels like it moves the pin farther away.

Reviewed-by: alexflurieagility <alexflurieagility@users.noreply.github.com>
