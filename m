From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Tue, 08 Apr 2025 15:41:25 +0000
Message-ID: <396196.c2786875267@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2786875267
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like there is a bit of repetitive code for the "officially" distributed plugins from yazi-rs/plugins (`installPhase` particularly) . Could we abstract that to a helper function/builder (takes a `<name>` of a plugin -> `<name>.yazi` as pname, fetch from `yazi-rs/plugins` and do the installPhase stuff... etc)?

I was debating that, for sure... the main goal was to allow different source versions between the official repo still per a conversation on https://github.com/yazi-rs/plugins/issues/100
