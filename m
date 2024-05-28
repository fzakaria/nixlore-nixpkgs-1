From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: count naming collisions only for the last three shell versions
Date: Tue, 28 May 2024 18:32:37 +0000
Message-ID: <314893.c2135878379@nixpkgs.nixlore.dev>
In-Reply-To: <314893@nixpkgs.nixlore.dev>
References: <314893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314893#issuecomment-2135878379
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: ah I noticed that `floating-dock` and `floating-dock-2` are completely different extension, I guess it would be better to use the name it was.

Well, in this case, there was no `gnomeExtensions.floating-dock` so renaming it to a shorter name would not be a problem, as long the old alias was kept.
