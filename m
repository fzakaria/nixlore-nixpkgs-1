From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-dyndns: configurable systemd frequency
Date: Thu, 04 Jul 2024 04:48:56 +0000
Message-ID: <324464.c2208113191@nixpkgs.nixlore.dev>
In-Reply-To: <324464@nixpkgs.nixlore.dev>
References: <324464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324464#issuecomment-2208113191
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why nullable? the service doesn't serve much point if it doesn't run, right?

I guess it would provide a way for the user to do on-demand dyndns sync without polling 🤷 theoretically that could be useful.
