From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Fri, 28 Jun 2024 00:29:51 +0000
Message-ID: <288931.c2195875161@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2195875161
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The binary works, it's just a bit sad that it's not built from source...

@wegank my most recent push fixes that! :smile: Was fun dive into MacOS build tooling for me.

This PR is currently failing on this check: "This PR does not cleanly list package outputs after merging."

How do I fix that? I can't seem to find a clear explanation of this.
