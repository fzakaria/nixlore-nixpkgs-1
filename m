From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk{,-flutter}
Date: Fri, 14 Mar 2025 13:16:19 +0000
Message-ID: <389638.c2724664826@nixpkgs.nixlore.dev>
In-Reply-To: <389638@nixpkgs.nixlore.dev>
References: <389638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389638#issuecomment-2724664826
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1613e88dab8b5db3963d565da9c0e3542da22077 ("rustPlatform.{importCargoLock,fetchCargoVendor}: remove broken symlinks before copying tree") is the first bad commit (for `nix-build -A rustdesk`).
