From: "Lewenhaupt" <Lewenhaupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: adding completions + removing redudant bin directory
Date: Sun, 13 Oct 2024 11:55:11 +0000
Message-ID: <348162.c2408948656@nixpkgs.nixlore.dev>
In-Reply-To: <348162@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162#issuecomment-2408948656
X-GitHub-Login: Lewenhaupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rename of the plugin breaks the home-manager module which relies on the old naming.
