From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] degit-rs: init at 0.1.2-unstable-2021-09-22
Date: Thu, 15 May 2025 10:05:01 +0000
Message-ID: <407279.c2883269626@nixpkgs.nixlore.dev>
In-Reply-To: <407279@nixpkgs.nixlore.dev>
References: <407279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407279#issuecomment-2883269626
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commits are not ordered properly. It's not a big deal but since you'll most probably make some other changes, please make sure they are properly ordered. The commit for adding you must be the first commit of the PR and the commit for adding the new derivation must be the last. Think of a story. The commits should tell a story when they are processed in a chronological order.
