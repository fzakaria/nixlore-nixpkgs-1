From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Mon, 03 Feb 2025 15:21:19 +0000
Message-ID: <378105.c2631310898@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2631310898
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could clone the leo project, and edit this part:

https://github.com/ProvableHQ/leo/blob/v2.4.1/leo/cli/helpers/updater.rs#L61-L76

to just `Err(CliError::cli_runtime_error("package must be updated via Nix"))`

And put that as a patch here.
