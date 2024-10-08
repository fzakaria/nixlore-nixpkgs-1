From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: fix build on Darwin
Date: Tue, 08 Oct 2024 23:24:23 +0000
Message-ID: <347008.c2400982103@nixpkgs.nixlore.dev>
In-Reply-To: <347008@nixpkgs.nixlore.dev>
References: <347008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347008#issuecomment-2400982103
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode I assume I should be able to build like so (and the error is why you've changed to draft)?

It’s a draft because it depends on https://github.com/NixOS/nixpkgs/pull/346043. Once that PR is merged, GitHub should (in theory) switch the branch to staging, then I can set it to ready. That’s about as close as GitHub gets to supporting stacked PRs.
