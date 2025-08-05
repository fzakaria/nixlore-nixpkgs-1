From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Tue, 05 Aug 2025 22:33:44 +0000
Message-ID: <420035.c3156833519@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3156833519
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.0.1.7 doesn't work either with the current setup, I tried to investigate it, experimented with a few things, but sadly nothing came out of it. (not knowing anything about how dotnet builds work before, might have impacted that.)
I'm especially confused how the workload step is replaced and how it works without the wasi-sdk?
