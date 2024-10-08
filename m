From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: monado
Date: Tue, 08 Oct 2024 09:23:54 +0000
Message-ID: <346273.c2399326203@nixpkgs.nixlore.dev>
In-Reply-To: <346273@nixpkgs.nixlore.dev>
References: <346273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346273#issuecomment-2399326203
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem as well, it did indeed only happen when I set `nixpkgs.config.cudaSupport = true;`. 
I got the error on commit 54aac082a4d9bb5bbc5c4e899603abfb76a3f6d6.
