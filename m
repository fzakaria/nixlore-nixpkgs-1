From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 11:45:41 +0000
Message-ID: <415695.c2962367894@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962367894
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am really not sure how pinging everyone and pinning the issue is going to help resolve the fundamental problems with this idea…

It feels like there’s a bit of Goodhart’s law going on here: we want browsers to have committers as maintainers, so let’s have a team of committers to add to all the browsers. But having a committer in the maintainers list is a proxy for there being a committer engaged enough and who cares enough about that specific browser to help keeping it updated. Making a catch‐all team so that every browser package satisfies the criteria defeats the point of the rubric without solving the fundamental issue of security‐sensitive packages needing individual attention from people who care about them specifically and are engaged enough with both Nixpkgs and the upstream project to be able to reliably keep on top of things.
