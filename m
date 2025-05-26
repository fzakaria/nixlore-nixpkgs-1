From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Mon, 26 May 2025 21:21:00 +0000
Message-ID: <360002.c2910646042@nixpkgs.nixlore.dev>
In-Reply-To: <360002@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#issuecomment-2910646042
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Hello again, the eval check is failing, probably due to the darwin label being added (as the package doesn't add support for it). I tried removing the rebuild-darwin label but that didn't trigger the re-run, so do you mind checking the PR again?
