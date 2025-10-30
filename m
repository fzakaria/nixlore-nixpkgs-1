From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghidra: Exec parameter in .desktop entry
Date: Thu, 30 Oct 2025 00:00:30 +0000
Message-ID: <419265.c3465331892@nixpkgs.nixlore.dev>
In-Reply-To: <419265@nixpkgs.nixlore.dev>
References: <419265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419265#issuecomment-3465331892
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using absolute paths in Exec is explicitly not recommended, as per https://github.com/NixOS/nixpkgs/issues/308324 which is working on removing it as much as possible.
