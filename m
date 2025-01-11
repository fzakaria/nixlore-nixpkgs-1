From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ls: cleanup
Date: Sat, 11 Jan 2025 21:07:03 +0000
Message-ID: <372936.c2585413963@nixpkgs.nixlore.dev>
In-Reply-To: <372936@nixpkgs.nixlore.dev>
References: <372936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372936#issuecomment-2585413963
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are you re-adding back `rec` in opposition to `let ... in ...`? Correct me if I'm wrong but `rec` should always be avoided unless it's it's impossible?

This is true. I changed for it to be more in line with what is done accross `nixpkgs`. I can revert it if you prefer though.
