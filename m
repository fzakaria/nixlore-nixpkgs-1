From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Tue, 09 Jan 2024 16:44:58 +0000
Message-ID: <278454.c1883406151@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1883406151
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@litchipi does it fail hard? Or is it a soft fail surfaced in the UI but otherwise not bringing down the service? If the latter, I'd say it's fine to leave it as a TODO for a future PR.

It might just be that this is a release candidate and not the proper 1.0
