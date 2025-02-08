From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 23:33:30 +0000
Message-ID: <380196.c2645982315@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645982315
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why can't we fix them _before_ merging?

That PR introduced a change which is very large. Building *every* package which is affected wouldn't be practical. There's a reason why staging exists. It's meant to help iron out issues but not every single issue. According to `search.nixos.org`, we have over 120,000 packages. Building & checking those would take a long time and a lot of storage.
