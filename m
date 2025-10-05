From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: add mkStructuredType
Date: Sun, 05 Oct 2025 14:14:49 +0000
Message-ID: <372501.c3369087806@nixpkgs.nixlore.dev>
In-Reply-To: <372501@nixpkgs.nixlore.dev>
References: <372501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372501#issuecomment-3369087806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, nothing is using nullability at the moment.

Why do you think that? AIUI this just needs a freeform type with pkgs.formats.foo and a value set to null. Doesn't sound exotic to me at all.
