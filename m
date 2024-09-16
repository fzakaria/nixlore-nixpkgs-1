From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduwuit: init at 0.4.6
Date: Mon, 16 Sep 2024 18:26:32 +0000
Message-ID: <339260.c2353613943@nixpkgs.nixlore.dev>
In-Reply-To: <339260@nixpkgs.nixlore.dev>
References: <339260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339260#issuecomment-2353613943
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't a module be provided too with options? :P

Right now conduwuit is compatible with the already existing conduit module. The conduwuit docs also currently recommend using the conduit module and just changing `services.conduit.package` to conduwuit.
