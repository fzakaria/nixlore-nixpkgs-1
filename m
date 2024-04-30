From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: Improve workflow for adding Vim plugins
Date: Tue, 30 Apr 2024 13:36:01 +0000
Message-ID: <294029.c2085354826@nixpkgs.nixlore.dev>
In-Reply-To: <294029@nixpkgs.nixlore.dev>
References: <294029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294029#issuecomment-2085354826
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: from me, this is incredibly confusing. I'm currently trying to add a plugin myself, and I'm kind of at a loss how to get `update.py` to show me the generated nix expression for that plugin only. And it seems like I am not the only one, here's at least one recent change that introduces a new plugin without updating `generated.nix`:

* 8626d6e461fb: Miss-spells the repo URL, so `update.py` 404s (should be `https://github.com/simonmclean/triptych.nvim`, note the `m` in `simonmclean`)
