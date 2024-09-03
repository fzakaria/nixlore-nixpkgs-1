From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmw: fix missing collada model file parsing
Date: Tue, 03 Sep 2024 05:46:39 +0000
Message-ID: <339058.c2325650754@nixpkgs.nixlore.dev>
In-Reply-To: <339058@nixpkgs.nixlore.dev>
References: <339058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339058#issuecomment-2325650754
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And opencollada does not work for that?

No. OSG specifically state that collada-dom is used. OpenCollada is a whole different project, and I see no mention anywere that one inherited from the other.
