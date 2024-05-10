From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: do not use unqualified 'cat' in execStart script
Date: Fri, 10 May 2024 21:13:46 +0000
Message-ID: <280720.r2050884851@nixpkgs.nixlore.dev>
In-Reply-To: <280720@nixpkgs.nixlore.dev>
References: <280720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280720#pullrequestreview-2050884851
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@martinetd this appears to work, so I'll approve.

If you have a way to set up an EnvironmentFile to avoid having to use Bash at all, I'm also interested in that. But there would have to be a way to avoid embedding the password in the EnvironmentFile.

Reviewed-by: telotortium <telotortium@users.noreply.github.com>
