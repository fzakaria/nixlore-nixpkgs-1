From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update cargo.lock
Date: Mon, 12 Aug 2024 15:35:53 +0000
Message-ID: <332269.c2284304243@nixpkgs.nixlore.dev>
In-Reply-To: <332269@nixpkgs.nixlore.dev>
References: <332269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332269#issuecomment-2284304243
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I feel about this complexity being added, especially since https://github.com/notify-rs/notify is the only Git dep at the moment and will hopefully be removed (provided they make a new patch release 🙏) by the next update.
