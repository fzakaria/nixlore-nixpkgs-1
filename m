From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: create `env-vars` file before writing data to it
Date: Sun, 18 Aug 2024 12:34:12 +0000
Message-ID: <335593.c2295246277@nixpkgs.nixlore.dev>
In-Reply-To: <335593@nixpkgs.nixlore.dev>
References: <335593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335593#issuecomment-2295246277
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy `install: /dev/stdin: Inappropriate file type or format`
It just doesn't like special files.
