From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 14:11:35 +0000
Message-ID: <380731.c3394510776@nixpkgs.nixlore.dev>
In-Reply-To: <380731@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#issuecomment-3394510776
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> regarding the `ProtectHome` variable: you commented on the hub, but I think it should be on the agent, right?

Correct, only the agent needs access AFAIU. The hub gets the data from one or more agents and is only responsible for handling that info - not collect any more data. So it shouldn't need access to the home directories.

> could take a look at https://github.com/NixOS/nixpkgs/pull/449260

:+1:
