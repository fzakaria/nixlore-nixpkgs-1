From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: doesn't include `nixdoc` for functions under `pkgs/`
Date: Thu, 02 Jan 2025 20:37:51 +0000
Message-ID: <369483.c2568348708@nixpkgs.nixlore.dev>
In-Reply-To: <369483@nixpkgs.nixlore.dev>
References: <369483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369483#issuecomment-2568348708
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because currently those comments are not doc comments in the sense of [RFC 145](https://github.com/NixOS/rfcs/pull/145). Adding a second `*` would fix that, and IIRC pointing `nixdoc` to the right files.
