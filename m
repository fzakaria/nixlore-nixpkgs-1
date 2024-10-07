From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: bring back xencpu plugin
Date: Mon, 07 Oct 2024 19:26:54 +0000
Message-ID: <347148.c2397715300@nixpkgs.nixlore.dev>
In-Reply-To: <347148@nixpkgs.nixlore.dev>
References: <347148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347148#issuecomment-2397715300
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.meta.availableOn` can be used for availability checks. Enabling functionality in a module should not automatically increase attack surface as root. An assertion or warning is a better idea.
