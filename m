From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyside6: fix eval on linux
Date: Fri, 15 Nov 2024 06:21:23 +0000
Message-ID: <356081.r2437751952@nixpkgs.nixlore.dev>
In-Reply-To: <356081@nixpkgs.nixlore.dev>
References: <356081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356081#pullrequestreview-2437751952
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Agh, sorry about this! Maybe `darwinVersionInputs` should include the conditional itself. I am confident that this fix is correct but won’t override the draft without @K900 taking a look.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
