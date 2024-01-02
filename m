From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] morgen: 3.0.1 -> 3.1.6
Date: Tue, 02 Jan 2024 19:28:38 +0000
Message-ID: <274212.c1874452944@nixpkgs.nixlore.dev>
In-Reply-To: <274212@nixpkgs.nixlore.dev>
References: <274212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274212#issuecomment-1874452944
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I searched through the packages in nixpkgs aiming to locate those that retrieve data from the web archive and possess an update script capable of automatically archiving the latest release to the web archive. Regrettably, I couldn't find any files meeting these criteria by grepping for files containing both `archive.org` and `updateScript`. 

Relying on a non-functional update script that might be functional again in the future isn't an ideal approach. I propose that, for the time being, we refrain from including an update script. Instead, we could consider incorporating it once a stable download URL becomes available again. If it appears that there won't be a stable download URL in the foreseeable future, we could also consider rewriting the script to handle automatic backups to the web archive, following your suggestion.
