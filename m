From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: fix starting a multiplayer game
Date: Wed, 12 Mar 2025 18:10:05 +0000
Message-ID: <389068.r2679438865@nixpkgs.nixlore.dev>
In-Reply-To: <389068@nixpkgs.nixlore.dev>
References: <389068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389068#pullrequestreview-2679438865
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than hosting this file in nixpkgs, use a `fetchurl` to get it from a good location.
