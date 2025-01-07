From: "hw-lunemann" <hw-lunemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Tue, 07 Jan 2025 21:32:35 +0000
Message-ID: <371837.c2576260473@nixpkgs.nixlore.dev>
In-Reply-To: <371837@nixpkgs.nixlore.dev>
References: <371837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371837#issuecomment-2576260473
X-GitHub-Login: hw-lunemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just due to a test being dependent on the current year. Upstream has already fixed it last week, we just need to update it.
