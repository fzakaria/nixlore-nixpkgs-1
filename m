From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Tue, 02 Jul 2024 15:05:54 +0000
Message-ID: <310093.r2154137040@nixpkgs.nixlore.dev>
In-Reply-To: <310093@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#pullrequestreview-2154137040
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

correct me if i'm wrong, but it seems this is more of an application than a library. if this is the case, `buildPythonApplication` should be used here and the expression placed in `pkgs/by-name` - according to [the contributing guide](https://github.com/NixOS/nixpkgs/blob/0aeab749216e4c073cece5d34bc01b79e717c3e0/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function)
