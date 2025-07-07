From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-llama-server: fix meta.description
Date: Mon, 07 Jul 2025 10:03:02 +0000
Message-ID: <423105.c3044277021@nixpkgs.nixlore.dev>
In-Reply-To: <423105@nixpkgs.nixlore.dev>
References: <423105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423105#issuecomment-3044277021
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa because it's being [used in the `llm` python module](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/llm/default.nix#L159) to create a list of packaged plugins.
