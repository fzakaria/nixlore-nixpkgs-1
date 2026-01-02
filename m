From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Fri, 02 Jan 2026 11:46:33 +0000
Message-ID: <343210.c3705161413@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-3705161413
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stopped to focus on the changes needed for 25.11, but I picked it back up in early December. I have Swift 6.2.3 bootstrapping on Darwin using the restored support for building a bootstrap compiler with just C++.

I’m currently working on splitting out the stdlib into its own derivation. After that, I need to update the bootstrap to use it, then I want to investigate whether I can (ab)use prebuilts to build Swift dependencies in separate derivations.
