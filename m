From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildEnv: builder.pl: use signature and move the `ignoreSingleFileOutputs` parameter after the collision-related ones
Date: Wed, 11 Dec 2024 17:20:48 +0000
Message-ID: <364203.r2496343329@nixpkgs.nixlore.dev>
In-Reply-To: <364203@nixpkgs.nixlore.dev>
References: <364203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364203#pullrequestreview-2496343329
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding tests is a good idea. The Perl passes my reading of it and a quick build on Big Computer. The parameter order changes to keep collision-related parameters together make sense.
