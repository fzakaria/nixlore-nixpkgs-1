From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Wed, 01 May 2024 13:54:32 +0000
Message-ID: <308138.c2088499407@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2088499407
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upon yet further inspection and noticing the ofborg failures I found that the addition of the "patch" version attr was half baked. Not all branches had this attribute, so I filled it in with 0 in the default case.

Actually, I purposefully wanted not all versions to have it it. The problem was I did the `toString` *after* the non-`null` check.
