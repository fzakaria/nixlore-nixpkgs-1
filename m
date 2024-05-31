From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-manual: init
Date: Fri, 31 May 2024 17:38:15 +0000
Message-ID: <311459.c2142706740@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459#issuecomment-2142706740
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should not add the docs with pkgs-by-name, but via an overlay or add an exclude from checks since it will always import files from /doc ?

I've put this PR in draft mode while figuring out the way forward with `nixpkgs-check-by-name` rules. No such exclusion mechanism exists today, and there's a real use case for it here, I think.

I'm going to have better availability to contribute to open source during the summer. That's when I plan on re-engaging with this.
