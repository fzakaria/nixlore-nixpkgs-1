From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: disable a problematic test
Date: Sun, 02 Feb 2025 10:05:03 +0000
Message-ID: <378769.c2629327168@nixpkgs.nixlore.dev>
In-Reply-To: <378769@nixpkgs.nixlore.dev>
References: <378769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378769#issuecomment-2629327168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900: since this test is about the lua-based `http` module which I consider deprecated, I'd simply drop the test, at least as a short-term approach.
