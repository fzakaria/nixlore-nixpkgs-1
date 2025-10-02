From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Thu, 02 Oct 2025 16:38:58 +0000
Message-ID: <410741.c3362114401@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-3362114401
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just another data point: Ghostty semi-recently adopted an [AI assistance disclosure policy](https://github.com/ghostty-org/ghostty/blob/f11a4f7a683e2936ec97375868bca7a1ae879caf/CONTRIBUTING.md#ai-assistance-notice) that requires all issues and PRs to disclose whether they are written by generative AI (and which exact *parts* that were AI written), and puts the burden on the PR/issue author to be able to comprehend and withstand critical examinations of the PR/issue from maintainers. If maintainers judge the code to be too low-quality or the responses too non-cooperative, they are free to straight up close the PR.

It has already been adopted by other projects like [Ora](github.com/the-ora/browser/pull/48) for their AI policy, and I think it brings a good balance between a reasonable use of LLMs to automate tedious tasks and AI slop flooding our systems.
