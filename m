From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: listenOptions doesn't take effec
Date: Fri, 28 Feb 2025 18:04:01 +0000
Message-ID: <383904.c2691253151@nixpkgs.nixlore.dev>
In-Reply-To: <383904@nixpkgs.nixlore.dev>
References: <383904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383904#issuecomment-2691253151
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and actually NobbZ analysis seems to be right. It was originally also theoretically possible to mark sockets as restartIfChanged: https://github.com/NixOS/nixpkgs/pull/154809 but it was not considered during adding ini parsing in switch-to-configuration.

If you wanted to, you could try adding it though.
