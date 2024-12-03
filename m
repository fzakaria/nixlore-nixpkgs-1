From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] supercollider: Enable darwin platform support
Date: Tue, 03 Dec 2024 14:52:22 +0000
Message-ID: <353325.c2514791426@nixpkgs.nixlore.dev>
In-Reply-To: <353325@nixpkgs.nixlore.dev>
References: <353325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353325#issuecomment-2514791426
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt frameworks typically aren’t bundled in nixpkgs builds. `libQt5PrintSupport.5.dylib` should have an absolute path to its location in the store for its install name, but it has a bundle-relative one.
