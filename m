From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 20 May 2025 17:27:53 +0000
Message-ID: <384691.c2895275379@nixpkgs.nixlore.dev>
In-Reply-To: <384691@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#issuecomment-2895275379
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hartmnt worst case scenario is string concatting with `lib.majorVersion`, `lib.minorVersion` and `lib.patchVersion`. 
Alternatively I think you can do a string replace with "." to "" (empty space) on the `version` variable.
