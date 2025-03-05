From: "EmanuelM153" <EmanuelM153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eliza: init at 0-unstable-2025-02-21
Date: Wed, 05 Mar 2025 14:33:46 +0000
Message-ID: <386830.c2701121264@nixpkgs.nixlore.dev>
In-Reply-To: <386830@nixpkgs.nixlore.dev>
References: <386830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386830#issuecomment-2701121264
X-GitHub-Login: EmanuelM153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the review
With respect to the tests, they are not executed when running the program with a --help argument, so instead we can pass some random words to the program stdin to execute them.
