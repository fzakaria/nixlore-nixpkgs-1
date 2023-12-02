From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nifi: 1.23.2 -> 1.24.0
Date: Sat, 02 Dec 2023 12:21:51 +0000
Message-ID: <271408.r1760865896@nixpkgs.nixlore.dev>
In-Reply-To: <271408@nixpkgs.nixlore.dev>
References: <271408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271408#pullrequestreview-1760865896
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes [CVE-2023-49145](https://nifi.apache.org/security.html#CVE-2023-49145).

The [1.24.0 release notes](https://cwiki.apache.org/confluence/display/NIFI/Release+Notes#ReleaseNotes-Version1.24.0) does not look too scary, I'm going to tag this to be backported to the stable releases.

Result of `nixpkgs-review pr 271408` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- nifi

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
