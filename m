From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interactive tests leave files in `/tmp`, causing problems for other users
Date: Tue, 29 Oct 2024 17:29:26 +0000
Message-ID: <352146.c2444921873@nixpkgs.nixlore.dev>
In-Reply-To: <352146@nixpkgs.nixlore.dev>
References: <352146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352146#issuecomment-2444921873
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be even worse than I thought. It seems that even a test that's terminated normally (`C-d`) leaves some files behind at `/tmp/vm-state-*`, causing the same test to fail when run by another user.
