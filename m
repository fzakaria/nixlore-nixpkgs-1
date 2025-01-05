From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Sun, 05 Jan 2025 19:05:46 +0000
Message-ID: <356109.c2571721744@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#issuecomment-2571721744
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ghidra issue was an upstream issue that has been fixed in the meantime: https://github.com/NationalSecurityAgency/ghidra/commit/20285e267d110cfa585676dfd40804a59031598b 

This will require us to patch ghidra or wait for their next release, which could take a while. Anyhow, I wouldn't block this PR on that issue, we can deal with that in whatever way in a followup PR.
