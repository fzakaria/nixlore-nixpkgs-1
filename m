From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddnet 18.1 -> 18.2 (plus one patch to workaround a libcurl problem)
Date: Mon, 03 Jun 2024 16:12:48 +0000
Message-ID: <309360.c2145612699@nixpkgs.nixlore.dev>
In-Reply-To: <309360@nixpkgs.nixlore.dev>
References: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360#issuecomment-2145612699
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems the curl fix has not hit unstable yet, i thought is might be a side effect of 24.05 release (very uneducated guess..), so i was waiting for that

what about merging this version with the patch and remove the patch in a later update, when it is no longer needed?
