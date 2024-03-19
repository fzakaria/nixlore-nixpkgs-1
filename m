From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.scikit-learn on x86_64-darwin
Date: Tue, 19 Mar 2024 13:30:52 +0000
Message-ID: <297175.c2007185217@nixpkgs.nixlore.dev>
In-Reply-To: <297175@nixpkgs.nixlore.dev>
References: <297175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297175#issuecomment-2007185217
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tests were recently disabled on all darwin platforms https://github.com/NixOS/nixpkgs/pull/295458/commits/e264d4f4ac03dd7c1ed0e17c5279277199b3a9cf but the bug is still there.
