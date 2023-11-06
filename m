From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses.parity70: mark non-free
Date: Mon, 06 Nov 2023 23:34:37 +0000
Message-ID: <265873.c1797033098@nixpkgs.nixlore.dev>
In-Reply-To: <265873@nixpkgs.nixlore.dev>
References: <265873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265873#issuecomment-1797033098
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing we could do would be to remove the license for now.  Nothing in Nixpkgs uses it, and Nixpkgs doesn't have to be an exhaustive list of every license ever invented.

By the time a package using it actually exists, we might have more clarity from license reviewers.
