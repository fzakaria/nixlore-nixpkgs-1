From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: rebase cxx-header-collision.patch
Date: Sun, 12 Jan 2025 18:12:39 +0000
Message-ID: <370365.c2585855744@nixpkgs.nixlore.dev>
In-Reply-To: <370365@nixpkgs.nixlore.dev>
References: <370365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370365#issuecomment-2585855744
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I do wonder if this should be aimed at staging to save `pkgsLLVM` users from unexpected rebuilds, even though hydra isn't affected.

Historically, `pkgsLLVM` has been exempt due to the low number of expect users. Plus, many things people might need don't work in nixpkgs without using my Nixpkgs LLVM workspace repo.
