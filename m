From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gates_of_skeldal: init at 0-unstable-2025-05-02
Date: Sat, 03 May 2025 08:18:21 +0000
Message-ID: <403586.c2848513385@nixpkgs.nixlore.dev>
In-Reply-To: <403586@nixpkgs.nixlore.dev>
References: <403586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403586#issuecomment-2848513385
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So seems that the games is atm only buildable for Linux (maybe Windows, but don't care) and darwin has a lot of compilation issue.

Will open MR for the 2 fixes but will need more porting. So for now I marked it as pure Linux platform.
