From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Fri, 09 Aug 2024 10:36:14 +0000
Message-ID: <319047.c2277656036@nixpkgs.nixlore.dev>
In-Reply-To: <319047@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#issuecomment-2277656036
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks mesa build on riscv, as the valgrind is currently not supported on riscv, and the option for removing it from the buildInputs is deleted in this PR.
