From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: verapdf
Date: Wed, 25 Feb 2026 09:59:51 +0000
Message-ID: <423208.c3958120462@nixpkgs.nixlore.dev>
In-Reply-To: <423208@nixpkgs.nixlore.dev>
References: <423208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423208#issuecomment-3958120462
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this issue as verapdf currently builds without failures. Pull request #463234 introduced a fix intended to prevent the recurring hash mismatches in the Maven dependencies. Please feel free to reopen this issue if the non-deterministic output hashes resurface.
