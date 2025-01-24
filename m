From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 03:26:40 +0000
Message-ID: <376292.r2571563153@nixpkgs.nixlore.dev>
In-Reply-To: <376292@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292#pullrequestreview-2571563153
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The correct fix is probably adding `patchPythonScript $out/share/wike/wike-sp`. You are reimplementing python builder and wrapping resulting binary twice.
