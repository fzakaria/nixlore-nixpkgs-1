From: "dghubble" <dghubble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: for python3.11-gssapi-1.8.3 failed with exit code 1;
Date: Sat, 01 Jun 2024 01:32:47 +0000
Message-ID: <314542.c2143201586@nixpkgs.nixlore.dev>
In-Reply-To: <314542@nixpkgs.nixlore.dev>
References: <314542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314542#issuecomment-2143201586
X-GitHub-Login: dghubble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this on nixpkgs 24.05 on Darwin as well, seems like this package is trying to run some tests and shouldn't be?

EDIT: Fixed on master, but hasn't been backported yet https://github.com/NixOS/nixpkgs/pull/313666
