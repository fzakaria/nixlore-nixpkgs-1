From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acpid's ac-power handler not executing scripts/commands on changes to the charging state
Date: Tue, 30 Jan 2024 21:34:22 +0000
Message-ID: <284168.c1917932709@nixpkgs.nixlore.dev>
In-Reply-To: <284168@nixpkgs.nixlore.dev>
References: <284168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284168#issuecomment-1917932709
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by: [acpid: Disable network access ](https://github.com/NixOS/nixpkgs/commit/fb8b20d90e69d93b6886a4cb80039ca185b73b89) @rht 
https://github.com/NixOS/nixpkgs/pull/281529
