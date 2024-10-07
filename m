From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: make sure libiconv is linked
Date: Mon, 07 Oct 2024 02:38:51 +0000
Message-ID: <346939.r2350725536@nixpkgs.nixlore.dev>
In-Reply-To: <346939@nixpkgs.nixlore.dev>
References: <346939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346939#pullrequestreview-2350725536
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks the build on `master` and needs stacking on top of the SDK rework.
