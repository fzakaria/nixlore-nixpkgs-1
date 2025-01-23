From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halide: 18.0.0 -> 19.0.0
Date: Thu, 23 Jan 2025 10:32:26 +0000
Message-ID: <375175.c2609447127@nixpkgs.nixlore.dev>
In-Reply-To: <375175@nixpkgs.nixlore.dev>
References: <375175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375175#issuecomment-2609447127
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right @GaetanLepage! I guess something changed in the way that `checkFlagsArray` is handled so tests aren't actually being disabled. Investigating...
