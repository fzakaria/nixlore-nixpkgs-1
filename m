From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant build failure for geventhttpclient
Date: Fri, 10 Jan 2025 12:13:23 +0000
Message-ID: <372632.c2582570994@nixpkgs.nixlore.dev>
In-Reply-To: <372632@nixpkgs.nixlore.dev>
References: <372632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372632#issuecomment-2582570994
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix was to upgrade gevent, which needs to pass through staging. https://github.com/NixOS/nixpkgs/pull/370782
