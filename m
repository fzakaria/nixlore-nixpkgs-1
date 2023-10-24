From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Tue, 24 Oct 2023 09:45:07 +0000
Message-ID: <262789.c1776877142@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1776877142
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed support for `aarch64-darwin` for now, as there are no host artifacts for the platform. In theory, the Flutter tool could be built natively, but the artifacts will always have to be used through Rosetta 2.

It's likely that the artifact hashes in this case will match `x86_64-darwin`, in which case support can be re-introduced - but I have no hardware to test on.
