From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 06:54:48 +0000
Message-ID: <381862.c2658421319@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658421319
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree with the key points of the problem statement, I do have a few serious objections that splitting lib to a separate repo is the only reasonable or by far the optimal solution. There is enough weighing trade-offs that I request this should be discussed RFC-style in a living document.

Specifically, some of these problems are independent, such as only-lib-download size and issue tracking, and treating them more carefully as such would open room for more creative approaches.
