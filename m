From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Wed, 04 Feb 2026 11:39:08 +0000
Message-ID: <343210.c3846938352@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3846938352
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting packages to edited is supposed
to make SwiftPM use whatever sources are in the `Packages` folder, but if `Packages.swift` in subfolders aren’t included in the top-level `Packages.resolved`, I’m going to need to add a way to handle that case.
