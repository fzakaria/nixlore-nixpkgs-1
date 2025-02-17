From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule: default to 1.24
Date: Mon, 17 Feb 2025 15:44:33 +0000
Message-ID: <381448.c2663483326@nixpkgs.nixlore.dev>
In-Reply-To: <381448@nixpkgs.nixlore.dev>
References: <381448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381448#issuecomment-2663483326
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Search for buildGo122Module in nixpkgs and switch it to buildGo124Module and you'll find some examples.

Okay but those already have a pinned go version, doesn't this PR only affect modules that require the latest golang version? I guess packages that require a specific go version and don't use it could be considered a packaging error instead of a "go update blocked because it broke package XYZ".
