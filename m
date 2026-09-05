From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-html-languageserver: init at 1.101.2
Date: Sat, 05 Sep 2026 02:56:58 +0000
Message-ID: <422691.c5548889100@nixpkgs.nixlore.dev>
In-Reply-To: <422691@nixpkgs.nixlore.dev>
References: <422691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422691#issuecomment-5548889100
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long silence, and thanks for the ping @riking!
This PR stalled because maintaining `add-typescript-deps.patch` across version updates turned out to be fragile and unmaintainable.

I've completely reworked the packaging to eliminate the patch and updated it to 1.136.1. Closing in favor of #560092.

Thanks for the earlier review and help, @yzhou216
