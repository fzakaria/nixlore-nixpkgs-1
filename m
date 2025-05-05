From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Mon, 05 May 2025 16:18:38 +0000
Message-ID: <402472.c2851529194@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2851529194
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azahi Is it a check problem or is it because the darwin build doesn't work in the first place?
That check is supposed to test the basic functionality of showing the program version and I doubt mold shows something on linux, but nothing on darwin and I have a feeling it didn't work before either, be that a nix problem or an upstream one, tho this is just a theory since I have no way to test darwin to see what is the problem.
Do I add darwin as being broken or just remove the check?
