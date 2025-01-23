From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 23 Jan 2025 13:33:14 +0000
Message-ID: <372931.r2569869316@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#pullrequestreview-2569869316
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff looks good to me. How should it be tested? I ran a few nixos tests, since it _looks_ like this is version of making the initrd is the one used there. They all came out fine.

@mweinelt told me that things that make all nixos tests rebuild ought to go to staging, even if they have small rebuild counts here.
