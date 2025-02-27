From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.firefox-unwrapped
Date: Thu, 27 Feb 2025 18:42:06 +0000
Message-ID: <385466.c2688805769@nixpkgs.nixlore.dev>
In-Reply-To: <385466@nixpkgs.nixlore.dev>
References: <385466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385466#issuecomment-2688805769
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue still occurs with jemalloc enabled so this is likely a C++ issue in Firefox's source.
