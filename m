From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: 2.18.2 -> 2.27.2
Date: Mon, 31 Mar 2025 07:29:44 +0000
Message-ID: <386586.c2765357943@nixpkgs.nixlore.dev>
In-Reply-To: <386586@nixpkgs.nixlore.dev>
References: <386586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386586#issuecomment-2765357943
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @emaryn , @drupol , thanks for this PR, but it  breaks tiledb on Darwin (see: https://github.com/NixOS/nixpkgs/pull/386586/checks?check_run_id=38421549193 and https://github.com/NixOS/nixpkgs/pull/386586/checks?check_run_id=38406932470). Did you check it ? Also, I can't see any review/approval before merge. 

@emaryn , are you able to help with fixing the build on Darwin ?
