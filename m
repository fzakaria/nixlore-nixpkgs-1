From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: isabelle and tlaps
Date: Mon, 13 Jan 2025 02:32:58 +0000
Message-ID: <373346.c2586068974@nixpkgs.nixlore.dev>
In-Reply-To: <373346@nixpkgs.nixlore.dev>
References: <373346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373346#issuecomment-2586068974
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is due to `_Static_assert` showing up in linux header files and effects other builds too. here is one fix for polyml: https://github.com/NixOS/nixpkgs/pull/372200
