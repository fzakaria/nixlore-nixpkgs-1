From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmw: fix missing collada model file parsing
Date: Tue, 03 Sep 2024 06:08:33 +0000
Message-ID: <339058.c2325676178@nixpkgs.nixlore.dev>
In-Reply-To: <339058@nixpkgs.nixlore.dev>
References: <339058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339058#issuecomment-2325676178
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have the same soname? I see collada-dom have libcollada-dom2.5-dp.so while opencollada only have .a for static linking. Now, maybe I don’t understand it correctly (or have failed to build opencollada with the dynamic flag, but isn’t that the default on NixPkgs) ? Anyway, I’ll split those commits.
