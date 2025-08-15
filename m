From: "stringang" <stringang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 15 Aug 2025 07:13:43 +0000
Message-ID: <403518.c3190818860@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-3190818860
X-GitHub-Login: stringang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue, where `poetry` is linking to `python312` instead of `python312Full`.

> When the virtual environment for a project is created with `poetry install` the symbolic link is written to the poetry venv to the first python found by poetry in the current enclosing environment

@cromachina Could you let me know where you found this? When I try to debug it, I never know where to start.
