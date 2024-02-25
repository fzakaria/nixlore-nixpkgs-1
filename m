From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbcl: missing sourceProvenance declarations
Date: Sun, 25 Feb 2024 17:34:41 +0000
Message-ID: <282476.c1963008493@nixpkgs.nixlore.dev>
In-Reply-To: <282476@nixpkgs.nixlore.dev>
References: <282476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282476#issuecomment-1963008493
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got nerd sniped by this, turns out the source provenance attribute needs to be a _list_ of source provenances 😆 😭
