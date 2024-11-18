From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: document commonly used fetchgit flags
Date: Mon, 18 Nov 2024 07:55:40 +0000
Message-ID: <355685.c2482196181@nixpkgs.nixlore.dev>
In-Reply-To: <355685@nixpkgs.nixlore.dev>
References: <355685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355685#issuecomment-2482196181
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fricklerhandwerk @GetPsyched I was not aware that you'd need to do this. You should probably announce the fact that you _must_ do this in the breaking changes for unstable thread.

I'm unsure how is this a breaking change. The CI will fail if the redirects aren't correct; it didn't fail for this PR simply because the CI on this PR ran before the redirects system was merged into `master`.
