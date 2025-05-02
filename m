From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 12:30:09 +0000
Message-ID: <354032.c2847094938@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-2847094938
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've addressed the feedback. Let me know if I missed something.

Regarding the proxy module, I can totally understand if you think it's too opinionated, or should not be included in nixpkgs. I just thought it be a good idea to have a singular exposed frontend, based mainly on [this file](https://github.com/netbirdio/netbird/blob/main/infrastructure_files/nginx.tmpl.conf) from netbird upstream. Netbirds seems to need some specific forwarding for all the services and I wanted to save others from having to go looking around the netbird codebase to find them.
