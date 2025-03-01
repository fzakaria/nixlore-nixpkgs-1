From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Sat, 01 Mar 2025 11:55:15 +0000
Message-ID: <376958.c2692167849@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-2692167849
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this issue likely to be related to a processes which Activity Monitor calls `.xcrun-wrapped` spawning infinite versions of itself? I've run into an issue where xcrun turned into a forkbomb and crashed my machine twice.
