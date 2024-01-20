From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: replace deprecated lastlog with lastlog2
Date: Sat, 20 Jan 2024 14:09:40 +0000
Message-ID: <282337.c1902105272@nixpkgs.nixlore.dev>
In-Reply-To: <282337@nixpkgs.nixlore.dev>
References: <282337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282337#issuecomment-1902105272
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think to fully maintain behaviour we probably also want to introduce pam_wtmpdb and enable both.
