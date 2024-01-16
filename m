From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clairvoyant: init at 3.1.2
Date: Tue, 16 Jan 2024 16:56:22 +0000
Message-ID: <281306.c1894139900@nixpkgs.nixlore.dev>
In-Reply-To: <281306@nixpkgs.nixlore.dev>
References: <281306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281306#issuecomment-1894139900
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good and it appears to work correctly.

@michaelgrahamevans Could you please update this PR to use the new by-name structure? See https://github.com/NixOS/nixpkgs/blob/c818613d0c826e83153937b93691174f8763979f/pkgs/by-name/README.md

@ofborg build clairvoyant
