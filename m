From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: magma
Date: Tue, 25 Mar 2025 16:06:23 +0000
Message-ID: <393035.c2751779626@nixpkgs.nixlore.dev>
In-Reply-To: <393035@nixpkgs.nixlore.dev>
References: <393035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393035#issuecomment-2751779626
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was that my build was happening in tmpfs and I ran out of memory. Increasing my tmpfs size and setting `cudaCapabilities` solved the issue (not sure if both were required). Thanks!
