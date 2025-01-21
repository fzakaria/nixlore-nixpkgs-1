From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xan: init at 0.42.0
Date: Tue, 21 Jan 2025 16:24:15 +0000
Message-ID: <375564.c2605191465@nixpkgs.nixlore.dev>
In-Reply-To: <375564@nixpkgs.nixlore.dev>
References: <375564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375564#issuecomment-2605191465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying what I said on Matrix: They have cut stable releases, but only on crates.io; see https://crates.io/crates/xan/versions. We should either fetch it from crates.io or identify the Git revision that corresponds to 0.41.0 and bump to that. (Ideally of course we convince upstream to start cutting Git tags.)
