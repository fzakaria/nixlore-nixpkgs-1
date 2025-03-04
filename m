From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 20:43:52 +0000
Message-ID: <386768.c2698859920@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#issuecomment-2698859920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test failure i got appears to refer to this line in this example: https://github.com/ReFirmLabs/binwalk/blob/4fdab3d464d97b68e0af9088df3f9e2e1545b21c/src/extractors/common.rs#L358

i believe it is a race condition in the testing code. look at how in each test the same /tmp directory is deleted and these are run in parallel
