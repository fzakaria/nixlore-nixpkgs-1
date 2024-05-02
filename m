From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notmuch: install the vim plugin
Date: Thu, 02 May 2024 10:04:06 +0000
Message-ID: <308348.c2090078091@nixpkgs.nixlore.dev>
In-Reply-To: <308348@nixpkgs.nixlore.dev>
References: <308348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308348#issuecomment-2090078091
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out there was issues with the mail gem, as we weren't setting RUBYLIB for it's dependencies. I've squash pushed a fix adapted from https://github.com/arcnmx/nixexprs/blob/master/pkgs/vimPlugins.nix that seems to work.
