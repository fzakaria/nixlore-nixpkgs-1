From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Tue, 08 Apr 2025 15:38:39 +0000
Message-ID: <396196.c2786867032@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2786867032
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is a bit of repetitive code for the "officially" distributed plugins from yazi-rs/plugins (`installPhase` particularly) . Could we abstract that to a helper function/builder (takes a `<name>` of a plugin -> `<name>.yazi` as pname, fetch from `yazi-rs/plugins` and do the installPhase stuff... etc)?
