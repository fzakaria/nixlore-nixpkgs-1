From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Avoid top-level `with ...;` in several packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 03:48:31 +0000
Message-ID: <299284.c2024345704@nixpkgs.nixlore.dev>
In-Reply-To: <299284@nixpkgs.nixlore.dev>
References: <299284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299284#issuecomment-2024345704
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. [This](https://github.com/NixOS/nixpkgs/actions/runs/8462117682/job/23182967347?pr=299284) is why I don't like doing ad-hoc, non-tool-assisted refactors -- applying CR feedback ends up causing regressions.

I need to find a workflow that lets me do pre-commit checks automatically. This remembering-to-do-it thing is for the birds.
