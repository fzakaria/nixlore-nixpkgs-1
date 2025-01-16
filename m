From: "johnbchron" <johnbchron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tailwindcss v4.0
Date: Thu, 16 Jan 2025 22:01:40 +0000
Message-ID: <374004.c2596998280@nixpkgs.nixlore.dev>
In-Reply-To: <374004@nixpkgs.nixlore.dev>
References: <374004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374004#issuecomment-2596998280
X-GitHub-Login: johnbchron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's a pretty big migration. v4 is quite desirable, but also v3 will still need to be kept around for a while.

Difference is outlined [here](https://tailwindcss.com/docs/v4-beta). It's not a drop in upgrade because there's a tooling change. `tailwind.config.js` is going away, all plugins will have to be migrated, etc. etc.

I'll get to work on the from-source v4 derivation.
