From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Gerbil 0.18
Date: Sun, 15 Oct 2023 19:27:35 +0000
Message-ID: <261120.c1763482357@nixpkgs.nixlore.dev>
In-Reply-To: <261120@nixpkgs.nixlore.dev>
References: <261120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261120#issuecomment-1763482357
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you have the power to make a choice from both sides. If on the upstream side you want to support OS version of find on macOS anyway in a bugfix release, then we can just use the same in Nixpkgs. If on the upstream side you prefer to recommend installing `gfind`, we can follow this and pass it on Nixpkgs side.
