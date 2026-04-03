From: "yanghuaxuan" <yanghuaxuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cocotb: marked as broken on aarch64-darwin due to missing ghdl dependency
Date: Fri, 03 Apr 2026 04:33:17 +0000
Message-ID: <385137.c4181829193@nixpkgs.nixlore.dev>
In-Reply-To: <385137@nixpkgs.nixlore.dev>
References: <385137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385137#issuecomment-4181829193
X-GitHub-Login: yanghuaxuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case, I'm curious if it would be possible to have a separate packages for Cocotb for Verilog and VHDL workflows. Save for a couple of tests, Cocotb generally does not have hard dependencies with both simulators.
