From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llvm-16.0.6
Date: Fri, 08 Mar 2024 23:14:49 +0000
Message-ID: <284056.c1986552680@nixpkgs.nixlore.dev>
In-Reply-To: <284056@nixpkgs.nixlore.dev>
References: <284056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284056#issuecomment-1986552680
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/292379; when this hits master, we shouldn't see this issue any more.
