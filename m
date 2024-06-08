From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Sat, 08 Jun 2024 06:45:42 +0000
Message-ID: <317861.c2155840644@nixpkgs.nixlore.dev>
In-Reply-To: <317861@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#issuecomment-2155840644
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to remove `util-linux` after switching to calling `zig` for the langref. It has been removed. Ofborg built everything except 1 instance of zig, both linux pass and 1 darwin passed so this should be good to go now.
