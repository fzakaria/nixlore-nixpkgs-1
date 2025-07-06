From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.ms-azuretools.vscode-containers: init at 2.0.3
Date: Sun, 06 Jul 2025 18:52:23 +0000
Message-ID: <422902.c3042337651@nixpkgs.nixlore.dev>
In-Reply-To: <422902@nixpkgs.nixlore.dev>
References: <422902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422902#issuecomment-3042337651
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easiest is to set the `hash` attribute to an empty string, then run the build locally. The build **will**  fail and it will print the correct hash to use. Then you just need to copy paste it in your expression.
