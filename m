From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 23:05:21 +0000
Message-ID: <380196.c2645975904@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645975904
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i mean adding more checks and be stricter is good, but what i don't get is why can't we make sure it doesn't cause regressions before merging it? this feels very reckless to me... (like, there is tooling to figure out what derivations have stopped building, _and_ we would have to fix them sooner or later anyway. why can't we fix them _before_ merging?)

related: #370750
