From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `buildDotnetModule`: fix handling `executables` with an empty list
Date: Tue, 02 Apr 2024 17:15:39 +0000
Message-ID: <295844.c2032612125@nixpkgs.nixlore.dev>
In-Reply-To: <295844@nixpkgs.nixlore.dev>
References: <295844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295844#issuecomment-2032612125
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a rough search, and `netcoredbg` was the only thing I found that uses `[]`, but it doesn't look like it would have an impact on the final derivation.
