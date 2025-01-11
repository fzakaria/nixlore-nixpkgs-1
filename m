From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] listmonk: 3.0.0 -> 4.1.0
Date: Sat, 11 Jan 2025 20:48:13 +0000
Message-ID: <373000.c2585403537@nixpkgs.nixlore.dev>
In-Reply-To: <373000@nixpkgs.nixlore.dev>
References: <373000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373000#issuecomment-2585403537
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this just means module needs to update to reflect upstream changes (and of course tests updated accordingly).

Edit: I briefly looked into what these breaking changes are. I think the major change for the test is that admin user is no longer configured in toml but is created via UI when url is first accessed. This is a bit annoying. Either this needs to be simulated in the test or test will need to setup database so that listmonk think this was already done.
