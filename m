From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: reuse http session across requests
Date: Tue, 28 Jan 2025 22:40:47 +0000
Message-ID: <377632.c2620202320@nixpkgs.nixlore.dev>
In-Reply-To: <377632@nixpkgs.nixlore.dev>
References: <377632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377632#issuecomment-2620202320
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, please point this at `staging`

(don't forget to rebase to the common merge base of staging and master `git rebase upstream/master --onto=upstream/staging...upstream/master`)
