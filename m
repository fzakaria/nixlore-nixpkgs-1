From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-toml: drop
Date: Wed, 02 Apr 2025 09:31:21 +0000
Message-ID: <392478.c2771984552@nixpkgs.nixlore.dev>
In-Reply-To: <392478@nixpkgs.nixlore.dev>
References: <392478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392478#issuecomment-2771984552
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't get why it was removed. In the initial message you say that it doesn't come with executables, but how does it matter? Here you just remove the plugin without providing any alternative, and say that whoever wants to use it should repackage it themselves. This is not the way the migration should be done.
