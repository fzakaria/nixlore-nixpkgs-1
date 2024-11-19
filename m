From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Cargo.lock` considered harmful
Date: Tue, 19 Nov 2024 11:03:19 +0000
Message-ID: <327063.c2485392460@nixpkgs.nixlore.dev>
In-Reply-To: <327063@nixpkgs.nixlore.dev>
References: <327063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327063#issuecomment-2485392460
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should ask the upstreams to provide it but if they don't cooperate, I think that's mostly unavoidable.

Well, https://github.com/NixOS/nixpkgs/issues/333702 would make each one of those packages add less to the tarball on the margin, though of course by amortizing the cost of the information across other packages (in a way that would provide value to maintainers and users). I agree that with the current scheme there’s not much we can do.
